param([string]$Root, [string]$SkillsRoot, [string]$Uv, [string]$Engine, [string]$Blender,
      [switch]$Native, [switch]$Characters, [switch]$HandModel, [switch]$Markers, [switch]$UniRig)
$ErrorActionPreference = 'Stop'
$results = [ordered]@{}
function Invoke-Check($name, $enabled, [scriptblock]$test) {
    if (!$enabled) { $results[$name] = 'SKIP'; return }
    try {
        & $test
        if (!$results.Contains($name)) { $results[$name] = 'PASS' }
    } catch {
        $results[$name] = 'FAIL'
        Write-Warning "$name failed. $($_.Exception.Message)"
    }
}
function Test-Dependencies($folder) {
    $PSNativeCommandUseErrorActionPreference = $false
    $log = (& $Uv pip check --python "$Root/$folder/Scripts/python.exe" 2>&1 | Out-String)
    if (!$LASTEXITCODE) { return }
    # The pinned Blender wheel imports successfully but reports a mismatched tag.
    if ($folder -eq 'characters/rig' -and $log -match 'Found 1 incompatibility\s+The package .bpy. was built for a different platform\s*$') {
        Write-Warning $log
        $results['UniRig'] = 'WARN'
    } else { throw $log }
}
function Test-Installed($paths) {
    foreach ($path in $paths) { if (Test-Path -LiteralPath "$Root/$path") { return $true } }
    return $false
}
$desktop = $Characters -or (Test-Installed 'characters/mpfb.zip')
$tracking = $desktop -or $HandModel -or (Test-Installed @('characters/landmarks','characters/pose_landmarker_full.task','characters/hand_landmarker.task'))
$cpp = $Native -or (Test-Installed @('verify-build','JoltPhysics-v5.7.0','meshoptimizer-v1.3','ozz-animation-0.17.0','recastnavigation-v1.6.0'))
$rig = $UniRig -or (Test-Installed @('characters/rig','characters/UniRig','characters/win-test','characters/skin-inference.ckpt'))
$restore = "$PSScriptRoot/characters/Restore.ps1"
Invoke-Check 'Skills' $true {
    & "$PSScriptRoot/Restore-Skills.ps1" -Destination $SkillsRoot -Blender $Blender -VerifyOnly
}
Invoke-Check 'Three.js and archives' $true {
    & "$PSScriptRoot/Setup.ps1" -Root $Root -SkipSkills -VerifyOnly
}
Invoke-Check 'Native SDKs' $cpp {
    & "$PSScriptRoot/Check-Native.ps1" -Root $Root
}
Invoke-Check 'Markers and calibration' ($Markers -or (Test-Installed 'markers')) {
    & "$PSScriptRoot/markers/Restore.ps1" -Root $Root -Uv $Uv -VerifyOnly
    Test-Dependencies 'markers/python'
}
Invoke-Check 'Pose and Hand' $tracking {
    & $restore -Root $Root -HandModel -Uv $Uv -VerifyOnly
    Test-Dependencies 'characters/landmarks'
}
Invoke-Check 'Blender and Unreal' $desktop {
    & $restore -Root $Root -DesktopOnly -Blender $Blender -Engine $Engine -Uv $Uv -VerifyOnly
}
Invoke-Check 'UniRig' $rig {
    & $restore -Root $Root -UniRig -Uv $Uv -VerifyOnly
    Test-Dependencies 'characters/rig'
}
foreach ($key in $results.Keys) { Write-Host "[$($results[$key])] $key" }
if ($results.Values -contains 'FAIL') { throw 'Verification failed. Review the warnings above.' }
