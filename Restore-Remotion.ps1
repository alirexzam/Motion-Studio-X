#requires -Version 7.4
param([Parameter(Mandatory)][string]$CodexHome)
$ErrorActionPreference = 'Stop'
$market = Join-Path $CodexHome 'marketplaces/msx-remotion'
$repo = "$market/plugins/remotion"
$pin = 'da3a729b2a7f1d4ee2a139f95cc0047c52b38bff'
if (!(Test-Path -LiteralPath $market)) {
    & git clone --no-checkout https://github.com/remotion-dev/codex-plugin.git $repo
    if ($LASTEXITCODE) { throw 'Remotion clone failed' }
    & git -C $repo checkout --detach $pin
    if ($LASTEXITCODE) { throw 'Remotion checkout failed' }
}
if ((& git -C $repo rev-parse HEAD) -ne $pin -or (& git -C $repo status --porcelain)) { throw 'Unexpected Remotion checkout. Existing files preserved.' }
$manifest = "$market/.agents/plugins/marketplace.json"
$json = '{"name":"msx-remotion","interface":{"displayName":"Motion Studio X Remotion"},"plugins":[{"name":"remotion","source":{"source":"local","path":"./plugins/remotion"},"policy":{"installation":"AVAILABLE","authentication":"ON_INSTALL"},"category":"Productivity"}]}'
if (!(Test-Path -LiteralPath $manifest)) {
    [IO.Directory]::CreateDirectory((Split-Path $manifest)) | Out-Null
    Set-Content -LiteralPath $manifest -Value $json
}
if ((Get-Content -Raw -LiteralPath $manifest).Trim() -cne $json) { throw 'Existing marketplace differs. Preserved.' }
& codex plugin marketplace add $market
if ($LASTEXITCODE) { throw 'Could not register the Remotion marketplace.' }
