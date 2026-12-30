"""Offline and live checkerboard calibration. No camera access on import."""
import argparse
from pathlib import Path

import cv2 as cv
import numpy as np

PATTERN = (9, 6)
MIN_VIEWS = 12


def board():
    return np.kron(np.indices((7, 10)).sum(0) % 2, np.ones((100, 100), np.uint8)).astype(np.uint8)


def target():
    return np.pad(board() * 255, 60, constant_values=255)


def marker_sheet():
    ar = cv.aruco
    sheet = np.full((840, 1440), 255, np.uint8)
    for i, (x, y) in enumerate([(100, 70), (1060, 70), (100, 490), (1060, 490),
                                (580, 70), (580, 490)]):
        family = ar.DICT_4X4_50 if i < 4 else ar.DICT_APRILTAG_36h11
        sheet[y:y+280, x:x+280] = ar.generateImageMarker(ar.getPredefinedDictionary(family), i, 280)
    return sheet


def corners(gray):
    ok, points = cv.findChessboardCorners(gray, PATTERN)
    if not ok:
        return None
    points = cv.cornerSubPix(gray, points, (5, 5), (-1, -1), (3, 25, 0.01))
    points = points.reshape(-1, 2)
    if points[0, 0] > points[8, 0]:
        points = points[::-1].copy()
    return points


def capture(device, size, count, screen):
    if count < MIN_VIEWS:
        raise ValueError(f"Capture at least {MIN_VIEWS} views")
    cap = cv.VideoCapture(device, cv.CAP_DSHOW)
    views = []
    try:
        cap.set(cv.CAP_PROP_FRAME_WIDTH, size[0])
        cap.set(cv.CAP_PROP_FRAME_HEIGHT, size[1])
        message = "Show the entire checkerboard and press Space. Esc cancels."
        display = cv.cvtColor(target(), cv.COLOR_GRAY2BGR) if screen else None
        while len(views) < count:
            ok, frame = cap.read()
            if not ok or frame.shape[1::-1] != size:
                raise RuntimeError("Camera unavailable or requested resolution unsupported")
            preview = (display.copy() if screen else
                       cv.resize(frame, (960, round(960 * size[1] / size[0]))))
            cv.putText(preview, f"{len(views)}/{count} {message}", (12, 32),
                       cv.FONT_HERSHEY_SIMPLEX, 0.65, (120, 60, 0) if screen else (0, 255, 255), 2)
            cv.imshow("Calibration preview", preview)
            key = cv.waitKey(10) & 255
            if key == 27 or cv.getWindowProperty("Calibration preview", cv.WND_PROP_VISIBLE) < 1:
                raise SystemExit("Capture cancelled")
            if key != 32:
                continue
            q = corners(cv.cvtColor(frame, cv.COLOR_BGR2GRAY))
            if q is None:
                message = "Board missing. Keep its white border visible."
            elif any(np.linalg.norm(q - old, axis=1).mean() < 0.02 * size[0] for old in views):
                message = "Similar view. Change the tilt or distance."
            else:
                views.append(q)
                message = "Accepted. Change angle, pause, then press Space."
    finally:
        cap.release()
        cv.destroyAllWindows()
    return np.asarray(views)


def fit(views, size):
    views = np.asarray(views, np.float32)
    if views.ndim == 4 and views.shape[2:] == (1, 2):
        views = views[:, :, 0, :]
    if views.shape[1:] != (54, 2) or not np.isfinite(views).all():
        raise ValueError("Expected finite 9 x 6 board corners in each view")
    if min(size) <= 0 or np.any(views < 0) or np.any(views >= size):
        raise ValueError("Check the original image resolution")
    obj = np.zeros((54, 3), np.float32)
    obj[:, :2] = np.mgrid[0:9, 0:6].T.reshape(-1, 2)
    pairs = []
    for q in views:
        _, mask = cv.findHomography(obj[:, :2], q, cv.RANSAC, 4.0)
        if mask is None or mask.sum() < 40:
            continue
        keep = mask.ravel().astype(bool)
        pairs.append((obj[keep], q[keep]))
    if len(pairs) < MIN_VIEWS:
        raise ValueError("Need at least 12 usable checkerboard views")

    def solve(data):
        objects, images = zip(*data)
        rms, k, d, rv, _ = cv.calibrateCamera(
            objects, images, size, None, None,
            flags=cv.CALIB_FIX_ASPECT_RATIO | cv.CALIB_ZERO_TANGENT_DIST | cv.CALIB_FIX_K3)
        normals = np.array([cv.Rodrigues(r)[0][:, 2] for r in rv])
        if (not np.isfinite(rms) or rms > 2 or not np.isfinite(k).all()
                or not np.isfinite(d).all() or np.max(np.ptp(normals, axis=0)) < 0.08):
            raise ValueError("Poor fit or too little tilt. Recapture from different angles.")
        return rms, k, d

    split = len(pairs) * 4 // 5
    _, k, d = solve(pairs[:split])
    errors = []
    for xyz, xy in pairs[split:]:
        ok, r, t = cv.solvePnP(xyz, xy, k, d)
        if not ok:
            raise ValueError("Validation pose failed")
        predicted = cv.projectPoints(xyz, r, t, k, d)[0].reshape(-1, 2)
        errors.append(float(np.sqrt(np.mean(np.sum((predicted - xy)**2, axis=1)))))
    if not np.isfinite(errors).all() or max(errors) > 2:
        raise ValueError("Held-out error exceeds two pixels. Check the target and recapture.")
    rms, k, d = solve(pairs)
    print(f"{len(pairs)} views, RMS {rms:.3f} px, held-out {min(errors):.3f} to {max(errors):.3f} px")
    return dict(K=k, D=d, size=size, rms=rms, validation_rms=errors, views=len(pairs))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    mode = parser.add_mutually_exclusive_group(required=True)
    mode.add_argument("--target", action="store_true", help="Write a checkerboard PNG")
    mode.add_argument("--markers", action="store_true", help="Write a mixed marker sheet PNG")
    parser.add_argument("--screen", action="store_true", help="Show the target instead of a camera preview")
    mode.add_argument("--camera", type=int, help="DirectShow camera index")
    mode.add_argument("--views", type=Path, help="Replay a local NumPy corner array")
    parser.add_argument("--size", type=int, nargs=2, default=(1280, 720), metavar=("WIDTH", "HEIGHT"))
    parser.add_argument("--count", type=int, default=20)
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    if args.output.exists():
        parser.error("Choose a new output file. Existing files are preserved.")
    if args.screen and args.camera is None:
        parser.error('--screen requires --camera')
    if args.target or args.markers:
        if args.output.suffix.lower() != ".png":
            parser.error("Target output must end in .png")
        with args.output.open("xb") as f:
            f.write(cv.imencode(".png", target() if args.target else marker_sheet())[1].tobytes())
        return
    if args.output.suffix.lower() != ".npz":
        parser.error("Calibration output must end in .npz")
    size = tuple(args.size)
    views = (np.load(args.views, allow_pickle=False) if args.views is not None
             else capture(args.camera, size, args.count, args.screen))
    result = fit(views, size)
    with args.output.open("xb") as f:
        np.savez(f, **result)


if __name__ == "__main__":
    main()
