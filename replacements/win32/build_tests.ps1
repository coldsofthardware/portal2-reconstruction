# Builds the four validation harnesses as Win32 console executables and
# runs each against its freshly built replacement DLL. The harness sources
# are shared with Linux; the Windows port shims live in win32\ (dlopen ->
# LoadLibrary in dlfcn.h, thiscall vtable bridging in vcall.hpp, POSIX io
# in compat.hpp via /FI).
param([string]$OutDir = (Join-Path $PSScriptRoot 'out'))
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot
$vcvars = 'C:\BuildTools\VC\Auxiliary\Build\vcvars32.bat'
if (!(Test-Path $vcvars)) { throw "vcvars32.bat not found" }
New-Item -ItemType Directory -Force $OutDir | Out-Null

$compat = Join-Path $PSScriptRoot 'compat.hpp'
$win32 = $PSScriptRoot
$cflags = "/nologo /utf-8 /std:c++20 /O2 /MT /W3 /EHsc /D_CRT_SECURE_NO_WARNINGS /DWIN32_LEAN_AND_MEAN /FI`"$compat`" /I`"$win32`" /I`"$root\steam`" /c"

$tests = @(
    @{ src = 'steam_test.cpp';    dll = 'steam_api.dll' },
    @{ src = 'localize_test.cpp'; dll = 'localize.dll' },
    @{ src = 'vaudio_test.cpp';   dll = 'vaudio_speex.dll' },
    @{ src = 'puzzle_test.cpp';   dll = 'puzzlemaker_dll.dll' }
)

$failed = @()
foreach ($t in $tests) {
    $src = Join-Path "$root\tests" $t.src
    $exe = Join-Path $OutDir ($t.src -replace '\.cpp$', '.exe')
    $obj = Join-Path $OutDir ($t.src -replace '\.cpp$', '.test.obj')
    cmd /c "`"$vcvars`" >nul 2>&1 && cl $cflags `"/Fo$obj`" `"$src`"" | Out-Null
    if ($LASTEXITCODE -ne 0) {
        Write-Output "COMPILE FAIL $($t.src)"
        cmd /c "`"$vcvars`" >nul 2>&1 && cl $cflags `"/Fo$obj`" `"$src`"" 2>&1 | Select-Object -First 12
        $failed += $t.src
        continue
    }
    # steam_test additionally exercises the internal async API directly, so
    # it links the library implementation objects exactly like the Linux
    # Makefile does ($(steam_objects) into the test binary).
    $extra = ''
    if ($t.src -eq 'steam_test.cpp') {
        $extra = ' async.obj exports.obj interfaces.obj remote.obj stats.obj workshop.obj'
        $extra = ($extra.Trim() -split ' ' | ForEach-Object { Join-Path $OutDir $_ }) -join ' '
    }
    cmd /c "`"$vcvars`" >nul 2>&1 && link /nologo /OUT:`"$exe`" /SUBSYSTEM:CONSOLE `"$obj`" $extra" | Out-Null
    if ($LASTEXITCODE -ne 0) { Write-Output "LINK FAIL $($t.src)"; $failed += $t.src; continue }
    $dll = Join-Path $OutDir $t.dll
    Write-Output "--- running $($t.src) against $($t.dll)"
    & $exe $dll 2>&1 | ForEach-Object { $_.ToString() } | Select-Object -Last 6 | ForEach-Object { "  $_" }
    if ($LASTEXITCODE -eq 0) { Write-Output "PASS $($t.src)" } else { Write-Output "FAIL $($t.src) exit $LASTEXITCODE"; $failed += $t.src }
}
if ($failed) { Write-Output "FAILED: $($failed -join ', ')"; exit 1 }
Write-Output 'all harnesses pass'
