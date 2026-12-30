#requires -Version 7
param([Parameter(Mandatory)][string]$Destination, [switch]$VerifyOnly, [string]$Blender)
$ErrorActionPreference = 'Stop'
$Destination = [IO.Path]::GetFullPath($Destination, $PWD.Path)
$skills = Get-Content "$PSScriptRoot/skills.lock.json" -Raw | ConvertFrom-Json
function Test-SkillFiles($Folder, $Skill) {
    foreach ($file in $Skill.files) {
        $path = Join-Path $Folder $file.path
        if (!(Test-Path -LiteralPath $path -PathType Leaf) -or
            (Get-FileHash -LiteralPath $path).Hash -ne $file.sha256) { return $false }
    }
    return $true
}
$conflicts = @()
foreach ($skill in $skills) {
    $target = Join-Path $Destination $skill.name
    if (Test-SkillFiles $target $skill) {
        Write-Host "Verified $target"
        continue
    }
    # Upgrade only a byte-identical prior release. Preserve local edits and unrelated files.
    if (!$VerifyOnly -and (Test-Path -LiteralPath $target)) {
        foreach ($file in $skill.files) {
            if (!$file.previousSha256) { continue }
            $path = Join-Path $target $file.path
            if (!(Test-Path -LiteralPath $path -PathType Leaf) -or
                (Get-FileHash -LiteralPath $path).Hash -ne $file.previousSha256) { continue }
            $tmp = "$path.$([guid]::NewGuid()).tmp"
            try {
                Copy-Item -LiteralPath (Join-Path $PSScriptRoot $file.local) -Destination $tmp
                if ((Get-FileHash -LiteralPath $tmp).Hash -ne $file.sha256) { throw "Invalid upgrade for $path" }
                [IO.File]::Move($tmp, $path, $true)
            } finally {
                if (Test-Path -LiteralPath $tmp) { Remove-Item -LiteralPath $tmp }
            }
        }
        if (Test-SkillFiles $target $skill) { Write-Host "Updated $target"; continue }
    }
    if ($VerifyOnly -or (Test-Path -LiteralPath $target)) {
        $conflicts += $target
        continue
    }
    # Publish only complete, checksum-verified directories on the same volume.
    $stage = Join-Path $Destination ('.msx-' + [guid]::NewGuid())
    try {
        foreach ($file in $skill.files) {
            $path = Join-Path $stage $file.path
            [IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($path)) | Out-Null
            if ($file.local) {
                Copy-Item -LiteralPath (Join-Path $PSScriptRoot $file.local) -Destination $path
            } else {
                Invoke-WebRequest "$($skill.source)/$($file.path)" -OutFile $path -MaximumRetryCount 2 -RetryIntervalSec 2
            }
        }
        if (!(Test-SkillFiles $stage $skill)) { throw "Checksum mismatch for $($skill.name)" }
        [IO.Directory]::Move($stage, $target)
        Write-Host "Installed $target"
    } finally {
        if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Recurse -Force }
    }
}
if ($conflicts) { throw "Missing or modified skills. Existing folders preserved. Check $($conflicts -join ', ')" }
Write-Host "Verified all $($skills.Count) Codex skills."
if ($VerifyOnly -and $Blender) {
    & $Blender -b --factory-startup --python-exit-code 1 -P "$PSScriptRoot/Check-BlenderSkills.py" -- $Destination
    if ($LASTEXITCODE) { throw 'Blender skill runtime check failed' }
}
