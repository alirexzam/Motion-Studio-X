"""Correct the known tag typo only for the verified official Windows CPython 3.11 build."""
import base64
import hashlib
from importlib import metadata
from pathlib import Path
import sys
import sysconfig
from tempfile import NamedTemporaryFile

# PyPI bpy-4.2.0-cp311-cp311-win_amd64.whl SHA256
# 26ce6210deb8316816938cb1c62c7fd257a8ef38d0c20b9f031a7a47a1492cac
BINARY = "7de7683b1763eb3e0df59b77b121dc89169f653e4098ecfc0d3aee0fcb4bfb84"
ORIGINAL = "8ebeee6d8d0b933ff25c7f457c57bd3d3b4b8463ac7fad9d66436f4d8ac920d1"


def replace_file(path, data):
    # Replace directory entries so shared uv cache hardlinks stay untouched.
    with NamedTemporaryFile(dir=path.parent, delete=False) as stream:
        temp = Path(stream.name)
        stream.write(data)
    try:
        temp.replace(path)
    finally:
        temp.unlink(missing_ok=True)


def entry(data):
    digest = base64.urlsafe_b64encode(hashlib.sha256(data).digest()).rstrip(b"=")
    return b"bpy-4.2.0.dist-info/WHEEL,sha256=" + digest + b"," + str(len(data)).encode()


def check(repair):
    prefix = Path(sys.prefix).resolve()
    if (prefix == Path(sys.base_prefix).resolve() or prefix.name != "rig"
            or sys.implementation.cache_tag != "cpython-311" or sysconfig.get_platform() != "win-amd64"):
        raise RuntimeError("Expected the dedicated Windows x64 Python 3.11 rig environment")
    dist = metadata.distribution("bpy")
    site = prefix / "Lib/site-packages"
    if (dist.version != "4.2.0" or dist.metadata["Requires-Python"] != "==3.11.*"
            or Path(dist.locate_file("")).resolve() != site):
        raise RuntimeError("Unexpected bpy release, interpreter requirement or location")
    binary = site / "bpy/__init__.pyd"
    with binary.open("rb") as stream:
        if hashlib.file_digest(stream, "sha256").hexdigest() != BINARY:
            raise RuntimeError("Unexpected bpy binary. Refusing tag correction.")
    info = site / "bpy-4.2.0.dist-info"
    wheel, record = info / "WHEEL", info / "RECORD"
    current, rows = wheel.read_bytes(), record.read_bytes()
    old = current.replace(b"cp311-cp311-win_amd64", b"cp39-cp39-win_amd64")
    if hashlib.sha256(old).hexdigest() != ORIGINAL:
        raise RuntimeError("Unrecognized bpy WHEEL metadata")
    new = old.replace(b"cp39-cp39-win_amd64", b"cp311-cp311-win_amd64")
    matches = [line for line in rows.splitlines() if line.startswith(b"bpy-4.2.0.dist-info/WHEEL,")]
    if matches not in ([entry(old)], [entry(new)]):
        raise RuntimeError("Unexpected bpy RECORD entry")
    import bpy
    if bpy.app.version != (4, 2, 0) or Path(bpy.__spec__.origin).resolve() != binary:
        raise RuntimeError("Unexpected Blender runtime")
    if current != new or matches != [entry(new)]:
        if not repair:
            raise RuntimeError("Rerun -UniRig without verification flags to correct bpy metadata")
        replace_file(wheel, new)
        replace_file(record, rows.replace(entry(old), entry(new)))
        print("Corrected bpy WHEEL tag and RECORD for CPython 3.11")
    print("Verified bpy 4.2.0 Windows CPython 3.11")


if __name__ == "__main__":
    check(sys.argv[1:] == ["--repair"])
