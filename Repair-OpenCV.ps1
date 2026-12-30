# Only call with a dedicated environment created by this setup kit.
function Repair-OpenCV {
    param([string]$Python, [string]$Uv)
    $prefix = Split-Path (Split-Path $Python)
    if (!(Test-Path -LiteralPath "$prefix/pyvenv.cfg")) { throw "Expected a virtual environment at $prefix" }
    $others = @(& $Python -B -c "from importlib.metadata import distributions; print(*[d.name for d in distributions() if d.name.lower().replace('_','-') in ('opencv-python','opencv-python-headless','opencv-contrib-python-headless')], sep=chr(10))" | Where-Object { $_ })
    if ($LASTEXITCODE) { throw 'Could not inspect OpenCV packages' }
    if ($others.Count) {
        Write-Host "Removing overlapping OpenCV packages from $prefix ($others)"
        & $Uv pip uninstall --python $Python @others
        if ($LASTEXITCODE) { throw 'OpenCV cleanup failed' }
    }
    # Removing a conflicting wheel can also remove files shared by the retained wheel.
    if ($others.Count -or !(Test-Path -LiteralPath "$prefix/Lib/site-packages/cv2/cv2.pyd")) {
        & $Uv pip install --python $Python --reinstall-package opencv-contrib-python --no-deps 'opencv-contrib-python==5.1.0.95'
        if ($LASTEXITCODE) { throw 'Rerun setup to restore the OpenCV contrib wheel' }
    }
}
