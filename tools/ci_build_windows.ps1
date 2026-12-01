# Unattended Windows reconstruction build for CI and local reproduction.
#
# Steps:
#   1. clone the public source mirror at a pinned commit (LFS smudge disabled;
#      the only LFS object is an unused Maya FBX SDK library)
#   2. validate expected source root directories
#   3. apply the repository overlay
#   4. generate + repair the v100 game solution and compile-tools solution
#   5. build both with MSBuild/MSVC 10.0 for Release|Win32
#   6. verify exact expected outputs exist in the sibling ..\game tree and
#      print names, sizes, and SHA-256 hashes
#
# No proprietary output is uploaded anywhere by this script; it only prints
# an inventory. Requires MSVC 10.0 already installed (see
# tools\ci_install_toolchain.ps1).
#
# Usage:
#   powershell -ExecutionPolicy Bypass -File tools\ci_build_windows.ps1 -WorkRoot D:\build
#   powershell -ExecutionPolicy Bypass -File tools\ci_build_windows.ps1 -SourceRoot C:\existing\src -SkipClone

param(
    [string]$WorkRoot = (Join-Path $env:TEMP 'portal2-ci-build'),
    [string]$SourceRoot,
    [switch]$SkipClone
)

$ErrorActionPreference = 'Stop'

$mirrorUrl = 'https://github.com/3kh0/portal-2.git'
$pinnedCommit = 'cbd804efac775f8b8a2d64b8b4d8960a3a8712bb'
$msbuild = 'C:\Windows\Microsoft.NET\Framework\v4.0.30319\MSBuild.exe'
$clPath = 'C:\Program Files (x86)\Microsoft Visual Studio 10.0\VC\bin\cl.exe'

if (!(Test-Path $clPath)) {
    throw "MSVC 10.0 not found at $clPath - run tools\ci_install_toolchain.ps1 first."
}
if (!(Test-Path $msbuild)) {
    throw "MSBuild not found at $msbuild"
}

$toolsDir = $PSScriptRoot

# ---------------------------------------------------------------- clone
if (!$SourceRoot) {
    $SourceRoot = Join-Path $WorkRoot 'src'
}

if (!$SkipClone) {
    if (Test-Path $SourceRoot) {
        Write-Output "Removing existing source tree $SourceRoot"
        Remove-Item $SourceRoot -Recurse -Force
    }
    New-Item -ItemType Directory -Force $WorkRoot | Out-Null
    Write-Output "Cloning $mirrorUrl ..."
    $env:GIT_LFS_SKIP_SMUDGE = '1'
    & git clone --no-checkout $mirrorUrl $SourceRoot
    if ($LASTEXITCODE -ne 0) { throw "git clone failed with exit code $LASTEXITCODE" }
    Push-Location $SourceRoot
    try {
        & git checkout $pinnedCommit
        if ($LASTEXITCODE -ne 0) { throw "git checkout $pinnedCommit failed with exit code $LASTEXITCODE" }
    } finally {
        Pop-Location
    }
}

# ------------------------------------------------- validate source tree
foreach ($dir in @('engine', 'game', 'public', 'lib', 'vpc_scripts', 'devtools')) {
    if (!(Test-Path (Join-Path $SourceRoot $dir))) {
        throw "Source tree at $SourceRoot is missing expected root directory '$dir'"
    }
}
Write-Output 'Source tree root directories validated.'

# ---------------------------------------------------------- apply overlay
Write-Output 'Applying overlay...'
& (Join-Path $toolsDir 'apply_overlay.ps1') -SourceRoot $SourceRoot
# .ps1 invocations do not set $LASTEXITCODE; failures throw under ErrorActionPreference Stop

# --------------------------------------------------- generate solutions
$env:VALVE_NO_AUTO_P4 = '1'
Write-Output 'Generating game solution (v100)...'
& (Join-Path $toolsDir 'generate_projects.ps1') -SourceRoot $SourceRoot -VisualStudioVersion 2010


Write-Output 'Generating compile-tools solution (v100)...'
& (Join-Path $toolsDir 'generate_projects.ps1') -SourceRoot $SourceRoot -VisualStudioVersion 2010 -GroupName '' -SolutionName compiletools -ProjectName @('vbsp','vmpi','vvis_dll','vvis_launcher','vrad_dll','vrad_launcher')


# --------------------------------------------------------- build solutions
foreach ($solution in @('game.sln', 'compiletools.sln')) {
    $solutionPath = Join-Path $SourceRoot $solution
    if (!(Test-Path $solutionPath)) { throw "Expected solution missing: $solutionPath" }
    Write-Output "Building $solution (Release|Win32)..."
    $logPath = Join-Path $WorkRoot ("build-" + ($solution -replace '\.sln$', '') + ".log")
    & $msbuild $solutionPath /t:Build /p:Configuration=Release /p:Platform=Win32 /m /v:m /fl "/flp:logfile=$logPath;verbosity=minimal"
    $exitCode = $LASTEXITCODE
    Write-Output "$solution build exit code: $exitCode (log: $logPath)"
    if ($exitCode -ne 0) { throw "$solution build failed with exit code $exitCode" }
}

# ---------------------------------------------------------- verify outputs
$outputRoot = Join-Path (Split-Path $SourceRoot -Parent) 'game'
$expected = @(
    'portal2.exe',
    'bin\engine.dll',
    'bin\vphysics.dll',
    'portal2\bin\client.dll',
    'portal2\bin\server.dll',
    'portal2\bin\matchmaking.dll',
    'portal2\bin\gc\gc.dll',
    'bin\vbsp.exe',
    'bin\vvis.exe',
    'bin\vrad.exe'
)

Write-Output ''
Write-Output '=== Build output inventory ==='
$failures = @()
foreach ($relative in $expected) {
    $path = Join-Path $outputRoot $relative
    if (!(Test-Path $path)) {
        $failures += "MISSING: $relative"
        Write-Output "MISSING  $relative"
        continue
    }
    $file = Get-Item $path
    if ($file.Length -eq 0) {
        $failures += "EMPTY: $relative"
    }
    $hash = (Get-FileHash $file.FullName -Algorithm SHA256).Hash
    Write-Output ("{0,-40} {1,12} bytes  sha256 {2}" -f $relative, $file.Length, $hash)
}

if ($failures.Count -ne 0) {
    throw "Output verification failed: $($failures -join '; ')"
}
Write-Output '=== All expected outputs present and nonzero ==='
exit 0
