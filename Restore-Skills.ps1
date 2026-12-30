#requires -Version 7
param([Parameter(Mandatory)][string]$Destination, [switch]$VerifyOnly)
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
            Invoke-WebRequest "$($skill.source)/$($file.path)" -OutFile $path -MaximumRetryCount 2 -RetryIntervalSec 2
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
