# Builds the four replacement libraries as 32-bit Windows DLLs with MSVC.
# Requires VS2022 Build Tools (C++20 support) — run from a x64/x86 Native Tools
# environment or let the script invoke vcvars32 itself.
param(
    [string]$OutDir = (Join-Path $PSScriptRoot 'out')
)
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot -Parent
New-Item -ItemType Directory -Force $OutDir | Out-Null

$vcvars = @(
    'C:\BuildTools\VC\Auxiliary\Build\vcvars32.bat',
    'C:\Program Files (x86)\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars32.bat',
    'C:\Program Files\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars32.bat',
    'C:\Program Files\Microsoft Visual Studio\2022\Community\VC\Auxiliary\Build\vcvars32.bat'
) | Where-Object { Test-Path $_ } | Select-Object -First 1
if (!$vcvars) { throw 'vcvars32.bat not found' }

$cflags = '/nologo /utf-8 /std:c++20 /O2 /MT /W3 /EHsc /D_CRT_SECURE_NO_WARNINGS /DWIN32_LEAN_AND_MEAN /FI"' + (Join-Path $PSScriptRoot 'compat.hpp') + '" /I"' + $PSScriptRoot + '" /I"' + (Join-Path $root 'steam') + '" /c'

function Build-Lib($name, $sources, $def) {
    $objs = @()
    foreach ($src in $sources) {
        $obj = Join-Path $OutDir ((Split-Path $src -Leaf) -replace '\.cpp$', '.obj')
        $objs += $obj
        $line = "cl $cflags `"/Fo$obj`" `"$src`""
        Write-Output "compile $src"
        cmd /c "`"$vcvars`" >nul 2>&1 && $line"
        if ($LASTEXITCODE -ne 0) { throw "compile failed: $src" }
    }
    $linkLine = "link /nologo /DLL /OUT:`"$(Join-Path $OutDir $name)`" /DEF:`"$(Join-Path $PSScriptRoot $def)`" " + (($objs | ForEach-Object { "`"$_`"" }) -join ' ')
    Write-Output "link $name"
    cmd /c "`"$vcvars`" >nul 2>&1 && $linkLine"
    if ($LASTEXITCODE -ne 0) { throw "link failed: $name" }
}

Build-Lib 'steam_api.dll' @(
    (Join-Path $root 'steam\async.cpp'),
    (Join-Path $root 'steam\exports.cpp'),
    (Join-Path $root 'steam\interfaces.cpp'),
    (Join-Path $root 'steam\remote.cpp'),
    (Join-Path $root 'steam\stats.cpp'),
    (Join-Path $root 'steam\workshop.cpp')
) 'steam_api.def'

Build-Lib 'localize.dll' @(
    (Join-Path $root 'localize\localize.cpp'),
    (Join-Path $root 'localize\text.cpp')
) 'localize.def'

Build-Lib 'puzzlemaker_dll.dll' @(
    (Join-Path $root 'puzzle\facade.cpp'),
    (Join-Path $root 'puzzle\p2c.cpp'),
    (Join-Path $PSScriptRoot 'itanium_typeinfo_stubs.cpp')
) 'puzzlemaker_dll.def'

# --- audio: vaudio_speex.dll against the speex sources bundled in the
# Portal 2 source tree (engine\voice_codecs\speex), which defines decode
# parity with retail by construction. Headers are mirrored under
# win32\include\speex because codec.cpp includes <speex/speex.h>.
$speexRoot = 'C:\Users\Administrator\repos\portal2-src-work\engine\voice_codecs\speex\source\libspeex'
if (Test-Path $speexRoot) {
    $speexSources = Get-ChildItem $speexRoot -Filter '*.c' | Where-Object { $_.Name -notmatch '^testenc' } | ForEach-Object { $_.FullName }
    $ccflags = '/nologo /O2 /MT /arch:IA32 /W2 /D_CRT_SECURE_NO_WARNINGS /DWIN32 /I"' + (Join-Path $PSScriptRoot 'include') + '" /I"' + $speexRoot + '" /c'
    $objs = @()
    foreach ($src in $speexSources) {
        $obj = Join-Path $OutDir ((Split-Path $src -Leaf) -replace '\.c$', '.obj')
        $objs += $obj
        if (!(Test-Path $obj)) {
            cmd /c "`"$vcvars`" >nul 2>&1 && cl $ccflags `"/Fo$obj`" `"$src`"" | Out-Null
            if ($LASTEXITCODE -ne 0) { throw "speex compile failed: $src" }
        }
    }
    $codecObj = Join-Path $OutDir 'codec.obj'
    cmd /c "`"$vcvars`" >nul 2>&1 && cl $cflags /arch:IA32 /I`"$(Join-Path $PSScriptRoot 'include')`" `"/Fo$codecObj`" `"$(Join-Path $root 'audio\codec.cpp')`""
    if ($LASTEXITCODE -ne 0) { throw 'codec.cpp compile failed' }
    $objs += $codecObj
    $linkLine = "link /nologo /DLL /OUT:`"$(Join-Path $OutDir 'vaudio_speex.dll')`" /DEF:`"$(Join-Path $PSScriptRoot 'vaudio_speex.def')`" " + (($objs | ForEach-Object { "`"$_`"" }) -join ' ')
    cmd /c "`"$vcvars`" >nul 2>&1 && $linkLine"
    if ($LASTEXITCODE -ne 0) { throw 'vaudio_speex link failed' }
    Write-Output 'vaudio_speex.dll built'
} else {
    Write-Output 'SKIP audio: bundled speex source tree not found'
}

Write-Output 'done'
