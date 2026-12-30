#requires -Version 7.3
param([Parameter(Mandatory)][string]$Root, [string]$Uv='uv', [switch]$VerifyOnly)
$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true
$base = Join-Path ([IO.Path]::GetFullPath($Root,$PWD.Path)) 'markers'
$revision = '94be783968e5091bcc9972c72c84fd63efce2935'
$src = "$base/source-3.4.5"
$sdk = "$base/AprilTag-3.4.5"
$build = "$base/build-3.4.5"
$python = "$base/python/Scripts/python.exe"
$packages = "$base/python/Lib/site-packages"
$licenses = "$base/licenses"
if (!$VerifyOnly) {
    New-Item -ItemType Directory -Force $licenses | Out-Null
    if (!(Test-Path "$src/.git")) {
        git clone --depth 1 --branch v3.4.5 https://github.com/AprilRobotics/apriltag.git $src
    }
}
if ((git -C $src rev-parse HEAD) -ne $revision) { throw 'Unexpected AprilTag revision' }
if (git -C $src status --porcelain --untracked-files=all) { throw 'Unexpected changes in the AprilTag source tree' }
if (!$VerifyOnly) {
    cmake -S $src -B $build -G 'Visual Studio 17 2022' -A x64 -DBUILD_PYTHON_WRAPPER=OFF -DBUILD_EXAMPLES=ON -DBUILD_SHARED_LIBS=ON "-DCMAKE_INSTALL_PREFIX=$sdk"
    cmake --build $build --config Release --target INSTALL --parallel 4
    if (!(Test-Path $python)) { & $Uv venv --python 3.11 "$base/python" }
    . "$PSScriptRoot/../Repair-OpenCV.ps1"
    Repair-OpenCV -Python $python -Uv $Uv
    & $Uv pip install --python $python -r "$PSScriptRoot/requirements.txt"
}
& $python -B "$PSScriptRoot/../Check-Packages.py" "$PSScriptRoot/requirements.txt"
foreach ($item in 'bin/apriltag.dll','bin/apriltag_demo.exe','lib/apriltag.lib','include/apriltag/apriltag.h') {
    if (!(Test-Path "$sdk/$item" -PathType Leaf)) { throw "Missing $item" }
}
function Restore-MarkerFile($source,$target) {
    if (!$VerifyOnly) {
        New-Item -ItemType Directory -Force (Split-Path $target) | Out-Null
        Copy-Item -LiteralPath $source -Destination $target
    }
    if (!(Test-Path -LiteralPath $target) -or (Get-FileHash -LiteralPath $source).Hash -ne (Get-FileHash -LiteralPath $target).Hash) {
        throw "Missing or modified $target. Rerun setup without -VerifyOnly."
    }
}
foreach ($file in 'AprilTag-BSD.txt','AprilTag-Windows-MIT.txt','Notices.md') {
    Restore-MarkerFile "$PSScriptRoot/$file" "$licenses/$file"
}
Restore-MarkerFile "$PSScriptRoot/../characters/Apache-2.0.txt" "$licenses/Apache-2.0.txt"
foreach ($file in 'LICENSE.txt','LICENSE-3RD-PARTY.txt') {
    Restore-MarkerFile "$packages/cv2/$file" "$licenses/OpenCV-$file"
}
$numpy = "$packages/numpy-2.4.6.dist-info/licenses"
if (!(Test-Path "$numpy/LICENSE.txt")) { throw 'Missing NumPy license' }
foreach ($file in Get-ChildItem -LiteralPath $numpy -Recurse -File) {
    Restore-MarkerFile $file.FullName (Join-Path "$licenses/NumPy" ([IO.Path]::GetRelativePath($numpy,$file.FullName)))
}
foreach ($file in 'calibrate.py','check.py','README.md') {
    Restore-MarkerFile "$PSScriptRoot/$file" "$base/$file"
}
& $python -B "$base/check.py"
