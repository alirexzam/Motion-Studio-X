#requires -Version 7.4
param([switch]$Install, [switch]$Require, [string]$CodexHome = $(if ($env:CODEX_HOME) { $env:CODEX_HOME } else { "$HOME/.codex" }))
$ErrorActionPreference = 'Stop'
$groups = Get-Content "$PSScriptRoot/providers.json" -Raw | ConvertFrom-Json -AsHashtable
$managed = (Get-Content "$PSScriptRoot/skills.lock.json" -Raw | ConvertFrom-Json).name
$all = @($managed) + @($groups.Values | ForEach-Object { $_ })
if ($all.Count -ne 64 -or ($all | Sort-Object -Unique).Count -ne 64) { throw 'Expected 64 distinct skill names' }
function Find-MissingSkills($folder, $names) {
    foreach ($name in $names) {
        $file = "$folder/$name/SKILL.md"
        if (!(Test-Path -LiteralPath $file -PathType Leaf) -or
            (Get-Content -LiteralPath $file -Raw) -notmatch "(?m)^name:\s*[`"']?$([regex]::Escape($name))[`"']?\s*$") { $name }
    }
}
function Test-ProviderFiles($plugin, $names) {
    if ($plugin -eq 'system') { return Find-MissingSkills "$CodexHome/skills/.system" $names }
    $best = @($names)
    foreach ($dir in Get-ChildItem "$CodexHome/plugins/cache/*/$plugin/*/skills" -Directory -ErrorAction SilentlyContinue) {
        $missing = @(Find-MissingSkills $dir.FullName $names)
        if ($missing.Count -lt $best.Count) { $best = $missing }
    }
    return $best
}
$total = 0
foreach ($key in $groups.Keys) {
    $plugin = $key.Split('@')[0]
    $names = $groups[$key]
    $missing = @(Test-ProviderFiles $plugin $names)
    if ($missing.Count -and $Install -and $plugin -ne 'system') {
        try {
            if ($plugin -eq 'remotion') { & "$PSScriptRoot/Restore-Remotion.ps1" -CodexHome $CodexHome }
            & codex plugin add $key
            if ($LASTEXITCODE) { Write-Warning "Install $plugin from the Codex plugin directory." }
        } catch { Write-Warning $_ }
        $missing = @(Test-ProviderFiles $plugin $names)
    }
    $total += $missing.Count
    if ($missing.Count) { Write-Warning "$plugin missing files for $($missing -join ', ')" }
    else { Write-Host "Found $($names.Count) skill files for $plugin" }
}
Write-Host "Provider files found: $(22-$total)/22. Account access and plugin activation are separate."
if ($Require -and $total) { throw "Missing $total provider skills. See README optional integrations." }
