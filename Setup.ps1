#requires -Version 7.4
param([switch]$InstallPlugins, [switch]$RequirePlugins, [string]$Root="$PSScriptRoot/.tools", [switch]$Native, [switch]$VerifyOnly, [switch]$VerifyAll,
      [switch]$Markers, [switch]$Characters, [switch]$HandModel, [switch]$UniRig, [string]$Blender, [string]$Engine, [string]$Uv="uv",
      [switch]$SkillsOnly, [switch]$SkipSkills,
      [string]$SkillsRoot="$(if ($env:CODEX_HOME) { $env:CODEX_HOME } else { "$HOME/.codex" })/skills")
$ErrorActionPreference = 'Stop'
$Root = [IO.Path]::GetFullPath($Root, $PWD.Path)
if ($InstallPlugins -and ($VerifyOnly -or $VerifyAll)) { throw 'Plugin installation cannot run during verification.' }
if (($InstallPlugins -or $RequirePlugins) -and ($SkipSkills -or (!$VerifyAll -and ($Characters -or $Markers -or $HandModel -or $UniRig)))) { throw 'Use plugin options with standard setup, SkillsOnly or VerifyAll.' }
if ($VerifyAll) {
    if ($VerifyOnly -or $SkillsOnly -or $SkipSkills) { throw 'Use -VerifyAll separately from selective checks.' }
    & "$PSScriptRoot/Verify-All.ps1" -RequirePlugins:$RequirePlugins -Root $Root -SkillsRoot $SkillsRoot -Uv $Uv -Engine $Engine -Blender $Blender -Native:$Native -Characters:$Characters -HandModel:$HandModel -Markers:$Markers -UniRig:$UniRig
    return
}
if ($Characters -and !$Engine) { throw 'Supply -Engine pointing to the Unreal Engine folder containing Plugins and Binaries.' }
if ($Markers) {
    if ($SkillsOnly -or $Native -or $SkipSkills) { throw 'Run -Markers separately from standard setup.' }
    & "$PSScriptRoot/markers/Restore.ps1" -Root $Root -Uv $Uv -VerifyOnly:$VerifyOnly
    if (!($Characters -or $HandModel -or $UniRig)) { return }
}
if ($Characters -or $HandModel -or $UniRig) {
    if ($SkillsOnly -or $Native -or $SkipSkills) { throw 'Run character setup separately from standard setup.' }
    & "$PSScriptRoot/characters/Restore.ps1" -Root $Root -Characters:$Characters -HandModel:$HandModel -UniRig:$UniRig -Blender $Blender -Engine $Engine -Uv $Uv -VerifyOnly:$VerifyOnly
    return
}
if ($SkillsOnly -and ($Native -or $SkipSkills)) { throw 'Use -SkillsOnly by itself or with -VerifyOnly.' }
if (!$SkipSkills) {
    & "$PSScriptRoot/Restore-Skills.ps1" -Destination $SkillsRoot -Blender $Blender -VerifyOnly:$VerifyOnly
    & "$PSScriptRoot/Check-Providers.ps1" -Install:$InstallPlugins -Require:($RequirePlugins -or $InstallPlugins)
}
if ($SkillsOnly) { return }
if (!$VerifyOnly) {
    New-Item -ItemType Directory -Force $Root | Out-Null
    npm.cmd ci --prefix $PSScriptRoot --ignore-scripts --no-audit --no-fund
    if ($LASTEXITCODE) { throw 'npm install failed' }
}
Push-Location $PSScriptRoot
try {
    & node --input-type=module -e "import {Scene} from 'three'; import {createRequire} from 'node:module'; const require=createRequire(import.meta.url); const v=require('./package-lock.json').packages['node_modules/three'].version; if(require('./node_modules/three/package.json').version!==v || !new Scene().isScene) throw Error('Run npm ci'); console.log('Three.js OK', v)"
    if ($LASTEXITCODE) { throw 'Three.js check failed' }
} finally { Pop-Location }
foreach ($item in (Get-Content "$PSScriptRoot/downloads.json" -Raw | ConvertFrom-Json)) {
    $file = Join-Path $Root ([IO.Path]::GetFileName($item.url))
    if (!(Test-Path $file) -and !$VerifyOnly) {
        Invoke-WebRequest $item.url -OutFile "$file.part"
        if ((Get-FileHash "$file.part").Hash -ne $item.sha256) { throw "Invalid download $file" }
        Move-Item "$file.part" $file
    }
    if ((Get-FileHash $file).Hash -ne $item.sha256) { throw "Checksum mismatch $file" }
    Write-Host "Verified $file"
    if (!$VerifyOnly) {
        [IO.Compression.ZipFile]::ExtractToDirectory($file, (Join-Path $Root $item.tool), $true)
    }
    $zip = [IO.Compression.ZipFile]::OpenRead($file)
    try {
        $stream = $zip.GetEntry($item.entry).Open()
        try { $expected = (Get-FileHash -InputStream $stream).Hash } finally { $stream.Dispose() }
        $installed = Join-Path "$Root/$($item.tool)" $item.entry
        if ((Get-FileHash -LiteralPath $installed).Hash -ne $expected) { throw "Restore modified file $installed by rerunning setup" }
    } finally { $zip.Dispose() }
}
if ($Native -and !$VerifyOnly) {
    $PSNativeCommandUseErrorActionPreference = $true
    function Invoke-BuildStep($exe, $arguments) {
        & $exe @arguments
        if ($LASTEXITCODE) { throw "$exe failed" }
    }
    function Install-Library($repo, $tag, $options) {
        $path = Join-Path $Root ($repo.Split('/')[-1] + '-' + $tag)
        if (!(Test-Path "$path/src")) {
            Invoke-BuildStep git @('clone','--depth','1','--branch',$tag,"https://github.com/$repo.git","$path/src")
        }
        $source = "$path/src"
        if ($repo -eq 'jrouwe/JoltPhysics') { $source += '/Build' }
        Invoke-BuildStep cmake (@('-S',$source,'-B',"$path/build",'-G','Visual Studio 17 2022','-A','x64',"-DCMAKE_INSTALL_PREFIX=$path",'-DCMAKE_POLICY_VERSION_MINIMUM=3.5') + $options)
        Invoke-BuildStep cmake @('--build',"$path/build",'--config','Release','--target','INSTALL','--parallel','2')
    }
    Install-Library 'jrouwe/JoltPhysics' 'v5.7.0' @('-DUSE_STATIC_MSVC_RUNTIME_LIBRARY=OFF','-DTARGET_SAMPLES=OFF','-DTARGET_VIEWER=OFF','-DTARGET_PERFORMANCE_TEST=OFF','-DINTERPROCEDURAL_OPTIMIZATION=OFF')
    Install-Library 'recastnavigation/recastnavigation' 'v1.6.0' @('-DRECASTNAVIGATION_DEMO=OFF','-DRECASTNAVIGATION_TESTS=OFF','-DRECASTNAVIGATION_EXAMPLES=OFF')
    Install-Library 'guillaumeblanc/ozz-animation' '0.17.0' @('-Dozz_build_msvc_rt_dll=ON','-Dozz_build_samples=OFF','-Dozz_build_howtos=OFF','-Dozz_build_tests=OFF','-Dozz_build_tools=OFF')
    Install-Library 'zeux/meshoptimizer' 'v1.3' @()
    $test = Join-Path $Root 'verify-build'
    Invoke-BuildStep cmake @('-S',"$PSScriptRoot/smoke",'-B',$test,'-G','Visual Studio 17 2022','-A','x64',"-DSDK=$($Root.Replace('\','/'))")
    Invoke-BuildStep cmake @('--build',$test,'--config','Release')
}
if ($Native) {
    & "$PSScriptRoot/Check-Native.ps1" -Root $Root
}
