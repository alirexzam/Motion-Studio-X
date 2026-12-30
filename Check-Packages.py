"""Verify direct pins and the shared cv2 namespace without changing the environment."""
from importlib import metadata
from pathlib import Path
import sys


def check(requirements):
    errors = []
    packages = list(metadata.distributions())
    for line in Path(requirements).read_text(encoding="utf-8").splitlines():
        if not line or line.startswith("#"):
            continue
        if " @ " in line:
            name, url = line.split(" @ ")
            expected = url.rsplit("/", 1)[1].split("-")[1]
        else:
            name, expected = line.split("==")
        try:
            actual = metadata.version(name)
        except metadata.PackageNotFoundError:
            actual = "missing"
        if actual != expected:
            errors.append(f"{name} expected {expected}, found {actual}")
    if Path(requirements).name != "rig.txt":
        providers = [d.name.lower().replace("_", "-") for d in packages
                     if d.name.lower().replace("_", "-") in {
                         "opencv-python", "opencv-python-headless",
                         "opencv-contrib-python", "opencv-contrib-python-headless"}]
        if providers != ["opencv-contrib-python"]:
            errors.append(f"Conflicting or missing OpenCV wheels: {providers}. Rerun setup without -VerifyOnly.")
    if errors:
        raise RuntimeError("\n".join(errors))
    if Path(requirements).name != "rig.txt":
        import cv2
        if cv2.__version__ != "5.1.0" or not hasattr(cv2.aruco, "ArucoDetector") or not cv2.currentUIFramework():
            raise RuntimeError("OpenCV needs the pinned contrib wheel with GUI support")
        print("OpenCV contrib OK", cv2.__version__, cv2.currentUIFramework())
    print("Package pins OK", Path(requirements).name)


if __name__ == "__main__":
    check(sys.argv[1])
