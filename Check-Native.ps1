param([string]$Root)
$ErrorActionPreference = 'Stop'
foreach ($file in 'JoltPhysics-v5.7.0/lib/Jolt.lib','meshoptimizer-v1.3/lib/meshoptimizer.lib',
    'ozz-animation-0.17.0/lib/ozz_animation_r.lib','ozz-animation-0.17.0/lib/ozz_base_r.lib',
    'recastnavigation-v1.6.0/lib/Recast.lib','FastNoise2/FastNoise2/bin/FastNoise.dll') {
    if (!(Test-Path -LiteralPath "$Root/$file" -PathType Leaf) -or !(Get-Item -LiteralPath "$Root/$file").Length) {
        throw "Missing or empty $file. Rerun -Native."
    }
}
$oldPath = $env:PATH
try {
    $env:PATH = "$Root/FastNoise2/FastNoise2/bin;$oldPath"
    & "$Root/verify-build/Release/check_sdk.exe"
    if ($LASTEXITCODE) { throw 'Native smoke test failed' }
} finally { $env:PATH = $oldPath }
