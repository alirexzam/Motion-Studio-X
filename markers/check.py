"""Run native and OpenCV checks on generated images without opening a camera."""
from pathlib import Path
import re
import subprocess
import tempfile
from importlib.metadata import version

import cv2 as cv
import numpy as np

from calibrate import corners, fit, marker_sheet, target


def require(condition, message):
    if not condition:
        raise RuntimeError(message)


def markers():
    require(version("opencv-contrib-python") == "5.1.0.95" and version("numpy") == "2.4.6",
            "Unexpected marker dependencies")
    ar = cv.aruco
    dictionary = ar.getPredefinedDictionary(ar.DICT_4X4_50)
    detector = ar.ArucoDetector(dictionary)
    board = marker_sheet()
    for expected in ({0, 1, 2, 3}, {1, 2, 3}):
        pts, ids, _ = detector.detectMarkers(board)
        require(ids is not None and set(ids.flatten()) == expected, "ArUco board detection failed")
        board[:400, :420] = 255
    print("ArUco board and partial obstruction OK")
    # Use the same partially hidden sheet for the native DLL test.
    demo = Path(__file__).resolve().parent / "AprilTag-3.4.5/bin/apriltag_demo.exe"
    with tempfile.TemporaryDirectory() as tmp:
        height, width = board.shape
        (Path(tmp) / "test.pgm").write_bytes(f"P5\n{width} {height}\n255\n".encode() + board.tobytes())
        result = subprocess.run([str(demo), "-f", "tag36h11", "test.pgm"], cwd=tmp,
                                check=True, capture_output=True, text=True, timeout=30)
        require(set(re.findall(r"id\s*\(\s*36x\s*11\)-\s*(\d+)\s*, hamming 0", result.stdout)) == {"4", "5"},
                f"Native AprilTag check failed: {result.stdout} {result.stderr}")
    print("Native AprilTag 36h11 IDs 4 and 5 OK")


def calibration():
    q = corners(target())
    require(q is not None and q.shape == (54, 2), "Checkerboard detection failed")
    xyz = np.zeros((54, 3), np.float32)
    xyz[:, :2] = np.mgrid[0:9, 0:6].T.reshape(-1, 2) - [4, 2.5]
    k = np.array([[910., 0, 640], [0, 910., 360], [0, 0, 1]])
    samples = []
    for t in np.linspace(0, 2*np.pi, 20, endpoint=False):
        r = np.array([0.3*np.sin(t), 0.4*np.cos(t), 0.12*np.sin(2*t)])
        pos = np.array([np.sin(t), 0.5*np.cos(t), 14+np.sin(t)])
        samples.append(cv.projectPoints(xyz, r, pos, k, None)[0])
    result = fit(samples, (1280, 720))
    require(np.max(np.abs(k-result["K"])) < 0.5, "Incorrect recovered camera intrinsics")
    print("Checkerboard, calibration and held-out projection OK")


if __name__ == "__main__":
    markers()
    calibration()
