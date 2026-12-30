param([string]$Root, [switch]$Characters, [switch]$DesktopOnly, [switch]$HandModel, [switch]$UniRig,
      [string]$Blender, [string]$Engine, [string]$Uv, [switch]$VerifyOnly)
$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $true
$base = Join-Path ([IO.Path]::GetFullPath($Root,$PWD.Path)) 'characters'
function Confirm-Asset($name,$url,$hash) {
    $file = Join-Path $base $name
    if (!(Test-Path $file) -and !$VerifyOnly) {
        New-Item -ItemType Directory -Force (Split-Path $file) | Out-Null
        & curl.exe -fSL --retry 3 --retry-all-errors --silent --show-error $url -o "$file.part"
        if ($LASTEXITCODE -or (Get-FileHash "$file.part").Hash -ne $hash) { throw "Invalid download for $name" }
        Move-Item "$file.part" $file
    }
    if ((Get-FileHash $file).Hash -ne $hash) { throw "Checksum mismatch for $name" }
    Write-Host "Verified $name"
}
function Restore-Python($name,$extraArgs) {
    $dir = "$base/$name"
    $python = "$dir/Scripts/python.exe"
    if (!$VerifyOnly) {
        if (!(Test-Path $python)) { & $Uv venv --python 3.11 $dir }
        if ($name -eq 'landmarks') {
            . "$PSScriptRoot/../Repair-OpenCV.ps1"
            Repair-OpenCV -Python $python -Uv $Uv
        }
        & $Uv pip install --python $python -r "$PSScriptRoot/$name.txt" @extraArgs
    }
    if (!(Test-Path $python)) { throw "Missing $python" }
    & $python -B "$PSScriptRoot/../Check-Packages.py" "$PSScriptRoot/$name.txt"
    if ($LASTEXITCODE) { throw "Package check failed in $dir" }
}
if ($Characters -or $HandModel) {
    $google = 'https://storage.googleapis.com/mediapipe-models'
    Confirm-Asset pose_landmarker_full.task "$google/pose_landmarker/pose_landmarker_full/float16/1/pose_landmarker_full.task" '5134A3AAD27A58B93DA0088D431F366DA362B44E3CCFBE3462B3827A839011B1'
    Confirm-Asset hand_landmarker.task "$google/hand_landmarker/hand_landmarker/float16/1/hand_landmarker.task" 'FBC2A30080C3C557093B5DDFC334698132EB341044CCEE322CCF8BCF3607CDE1'
    Restore-Python landmarks @()
    $notices = "$base/licenses/MediaPipe"
    $sdk = "$base/landmarks/Lib/site-packages/mediapipe-1.5.0.dist-info/licenses"
    $files = @{
        'Apache-2.0.txt' = "$PSScriptRoot/Apache-2.0.txt"
        'MediaPipe.md' = "$PSScriptRoot/MediaPipe.md"
        'SDK-LICENSE.txt' = "$sdk/LICENSE"
        'SDK-NOTICE.txt' = "$sdk/NOTICE"
    }
    if (!$VerifyOnly) { New-Item -ItemType Directory -Force $notices | Out-Null }
    foreach ($name in $files.Keys) {
        $source = $files[$name]
        $dest = "$notices/$name"
        if (!$VerifyOnly) { Copy-Item -LiteralPath $source -Destination $dest }
        if (!(Test-Path $dest) -or (Get-FileHash $dest).Hash -ne (Get-FileHash $source).Hash) {
            throw "Missing or modified $name. Rerun setup without -VerifyOnly."
        }
        Write-Host "Verified $name"
    }
    & "$base/landmarks/Scripts/python.exe" -B "$PSScriptRoot/check.py" $base
}
if ($Characters -or ($DesktopOnly -and $VerifyOnly)) {
    $hash = 'c075b3e9b94b8e5556a5f03f4653602d02ea306de08126e8f55ed6dee28a2dad'
    Confirm-Asset mpfb.zip "https://extensions.blender.org/download/sha256:$hash/add-on-mpfb-v2.0.18.zip" $hash
    if (!$Blender) { $Blender = 'blender' }
    if (!$VerifyOnly) {
        & $Blender -b --command extension install-file -r user_default "$base/mpfb.zip"
    }
    $mode = if ($VerifyOnly) { "verify" } else { "install" }
    & $Blender -b --python-exit-code 1 -P "$PSScriptRoot/blender.py" -- $mode
    if (!$Engine) { throw 'Supply -Engine pointing to the licensed Unreal Engine directory containing Plugins and Binaries.' }
    foreach ($plugin in 'Animation/IKRig/IKRig','MetaHuman/MetaHumanCharacter/MetaHumanCharacter') {
        $path = "$Engine/Plugins/$plugin.uplugin"
        $descriptor = Get-Content $path -Raw | ConvertFrom-Json
        if (!$descriptor.Modules) { throw "Missing modules in $path" }
        Write-Host "Found $plugin"
    }
}
if ($UniRig) {
    $rev = '6793c6640ff01c8fb389f3993434124bb43d2933'
    $src = "$base/UniRig"
    $work = "$base/win-test"
    $patch = "$PSScriptRoot/windows.patch"
    $oldSmudge = $env:GIT_LFS_SKIP_SMUDGE
    try {
        $env:GIT_LFS_SKIP_SMUDGE = '1'
        if (!$VerifyOnly -and !(Test-Path "$src/.git")) {
            git clone --no-checkout https://github.com/VAST-AI-Research/UniRig.git $src
            git -C $src -c core.autocrlf=false checkout --detach $rev
        }
        if ((git -C $src rev-parse HEAD) -ne $rev) { throw 'Unexpected UniRig revision' }
        if (!$VerifyOnly -and !(Test-Path $work)) {
            git -C $src -c core.autocrlf=false worktree add --detach $work $rev
            git -C $work apply $patch
        }
        if ((git -C $work rev-parse HEAD) -ne $rev) { throw 'Unexpected worktree revision' }
        git -C $work apply --reverse --check $patch
    } finally { $env:GIT_LFS_SKIP_SMUDGE = $oldSmudge }
    $hf = 'https://huggingface.co/VAST-AI/UniRig/resolve/36842e2b5947e9e60f89275b83208c8e74071c63'
    $skel = 'skeleton/articulation-xl_quantization_256/model.ckpt'
    $skin = 'skin/articulation-xl/model.ckpt'
    Confirm-Asset "UniRig/experiments/$skel" "$hf/$skel" 'd8cf9b42d56e7bc316d293597ecf8c4c39a8631cdd44a261ecf388242fabd0f4'
    Confirm-Asset "UniRig/experiments/$skin" "$hf/$skin" '9d40cf42fb9d4c10d8b373d9f4f557c6fbbc5ebacae7ae6b3dce5a0d8a18bc33'
    Restore-Python rig @('--index','https://download.pytorch.org/whl/cu124','--index-strategy','unsafe-best-match')
    Push-Location $base
    try {
        $py = "$base/rig/Scripts/python.exe"
        $repairArgs = @()
        if (!$VerifyOnly) { $repairArgs += '--repair' }
        & $py -B "$PSScriptRoot/check-bpy.py" @repairArgs
        & $Uv pip check --python $py
        & $py -B -c "import torch, bpy, torch_scatter, torch_cluster, spconv.pytorch, transformers, lightning; assert torch.cuda.is_available(); print(torch.cuda.get_device_name())"
        if (!$VerifyOnly) {
            New-Item -ItemType Directory -Force opt | Out-Null
            Copy-Item "$PSScriptRoot/config.json" opt/config.json
            & $py "$PSScriptRoot/extract-weights.py"
        }
        if ((Get-Item skin-inference.ckpt).Length -ne 1458368510 -or (Get-FileHash opt/config.json).Hash -ne (Get-FileHash "$PSScriptRoot/config.json").Hash) { throw 'Missing UniRig inference files' }
    } finally { Pop-Location }
}
