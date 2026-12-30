# AprilTag, ArUco and camera calibration

This optional Windows x64 installer runs separately from the standard tools. Use PowerShell 7.4 or later, Git, CMake, Visual Studio 2022 with Desktop development with C++ and the Windows SDK, and [uv](https://docs.astral.sh/uv/getting-started/installation/). The first run needs internet access. Pass `-Uv 'D:/Tools/uv.exe'` if uv is outside PATH.

From the repository root, choose a dedicated folder to share across projects. Omitting `-Root` uses the repository's ignored `.tools` directory.

~~~powershell
$root = 'D:/SDKs/MotionStudioX'
./Setup.ps1 -Markers -Root $root
./Setup.ps1 -Markers -Root $root -VerifyOnly
~~~

Setup checks out the pinned AprilTag 3.4.5 source and builds it locally. It installs the DLL, C headers, import library, CMake configuration and demonstration program in `markers/AprilTag-3.4.5` under the selected root. The CMake message about missing OpenCV concerns an optional C++ demo. Python OpenCV includes ArUco in the separate `markers/python` environment. No camera, game engine or GPU is needed for setup.

Verification checks the Git revision, source status, SDK files, Python package versions, installed tool copies and [license files](Notices.md). It generates a mixed sheet, covers one ArUco marker, checks the remaining IDs, runs the native detector and recovers known camera parameters from synthetic observations. It uses a temporary test image and never opens a camera. Repeat setup without `-VerifyOnly` after updating this repository or to restore missing notices. Keep the installed `markers/licenses` folder with the tools.

## Use the installed utilities

~~~powershell
$tools = Join-Path $root 'markers'
$python = Join-Path $tools 'python/Scripts/python.exe'
$tool = Join-Path $tools 'calibrate.py'
& $python -B $tool --markers --output "$root/markers.png"
& $python -B $tool --target --output "$root/checkerboard.png"
~~~

The mixed sheet has four 4x4-50 ArUco markers (0–3) and two AprilTag 36h11 markers (4–5). Keep the white margins. For camera calibration use the separate 10 by 7 square checkerboard with 9 by 6 inner corners. Print it flat without stretching, or display it on a flat monitor.

### Capture a new profile

~~~powershell
& $python -B $tool --camera 0 --size 1280 720 --screen --output "$root/camera-720p.npz"
~~~

Use your Windows DirectShow camera index. With `--screen`, point the camera at the board in the tool window. For a printed board, omit `--screen` to see the preview. Keep the entire board and white border visible, lock zoom and focus, and press Space while steady at each angle. Tilt the camera or board in both directions. Vary distance and cover different parts of the frame. Collect 20 views by default. Esc cancels. No camera frames are written to disk.

### Reuse existing observations

~~~powershell
& $python -B $tool --views "$root/views.npy" --size 1280 720 --output "$root/replayed.npz"
~~~

This optional input is a local NumPy array of corner positions in pixels, shaped `N × 54 × 2` or `N × 54 × 1 × 2` in row-major order. Live capture saves only the finished profile. Output files must be new.

The solver filters outliers, holds out the final views for a reprojection check and fits all usable views for the final profile. It assumes square pixels, zero tangential distortion and a standard perspective lens. It rejects insufficient tilt, fewer than 12 usable views or RMS errors above two pixels. The NPZ contains the camera matrix `K`, distortion coefficients `D`, image size, view count and pixel errors. Recalibrate when changing the lens, zoom, crop or capture mode. Reprojection error alone cannot establish physical distance accuracy. Keep personal profiles outside Git.
