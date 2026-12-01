# Installs a software-rendering Vulkan/DXVK chain into the assembled runtime.
#
# Portal 2 is a 32-bit D3D9 game. On a VM with no D3D9-capable adapter the
# runtime cannot create a device, so this script wires up:
#
#   d3d9.dll      - DXVK's 32-bit D3D9 implementation, taken from the legally
#                   downloaded depot 622 (bin\dxvk_d3d9.dll). DXVK upstream is
#                   zlib-licensed; the file used here is the one Valve already
#                   ships inside the legal Portal 2 depot.
#   vulkan-1.dll  - the 32-bit Vulkan loader extracted from the official
#                   Electron v38.2.0 win32-ia32 release. The Electron wrapper is
#                   MIT-licensed, but this specific binary is the Khronos
#                   Vulkan-Loader (Apache-2.0 upstream); treat it as such.
#   vulkan_lvp.dll - Mesa 26.3.1 Lavapipe x86 software Vulkan ICD from the
#                   mmozeiko/build-mesa GitHub release. Mesa core is MIT-licensed;
#                   llvmpipe links LLVM (Apache-2.0 with LLVM exceptions).
#   lvp_icd.i686.json - the ICD manifest pointing at vulkan_lvp.dll.
#
# The active render chain is: locally rebuilt shaderapidx9.dll -> depot DXVK
# d3d9.dll -> vulkan-1.dll loader -> Lavapipe ICD. Valve's shaderapivk.dll is
# not involved.
#
# None of these binaries are committed to git. Sources and hashes are pinned
# below; the script refuses to install a file whose hash does not match.
#
# Usage:
#   powershell -ExecutionPolicy Bypass -File tools\install_software_renderer.ps1
#
# Then launch with the generated runtime\launch_portal2_software.cmd, or set
# VK_ICD_FILENAMES to the ICD manifest before running portal2.exe.

param(
    [string]$RuntimeDir = (Join-Path (Split-Path $PSScriptRoot -Parent) 'runtime'),
    [string]$CacheDir = (Join-Path (Split-Path $PSScriptRoot -Parent) 'renderer-cache'),
    [string]$Depot622Dir = (Join-Path (Split-Path $PSScriptRoot -Parent) 'steamcmd\steamapps\content\app_620\depot_622'),
    [string]$SevenZip = 'C:\Program Files\7-Zip\7z.exe'
)

$ErrorActionPreference = 'Stop'

$electronUrl = 'https://github.com/electron/electron/releases/download/v38.2.0/electron-v38.2.0-win32-ia32.zip'
$electronSha256 = 'B3BD0DE05613AB5312013133DE1587C35FDFA22E11E1F76FCAF6EA0248128F0C'
$mesaUrl = 'https://github.com/mmozeiko/build-mesa/releases/download/26.3.1/mesa-lavapipe-x86-26.3.1.7z'
$mesaSha256 = 'A509106DF18079BE9DD0AF2868FFA06A13A53BD421F40282571354B30F332579'

function Get-PinnedFile {
    param([string]$Path, [string]$Url, [string]$Sha256)
    if (!(Test-Path $Path)) {
        Write-Output "Downloading $Url"
        Invoke-WebRequest -Uri $Url -OutFile $Path -UseBasicParsing
    }
    $actual = (Get-FileHash $Path -Algorithm SHA256).Hash
    if ($actual -ne $Sha256) {
        throw "Hash mismatch for $Path : expected $Sha256, got $actual. Delete the file and retry."
    }
    return $Path
}

if (!(Test-Path (Join-Path $RuntimeDir 'portal2.exe'))) {
    throw "Runtime not assembled at $RuntimeDir - run tools\assemble_runtime.ps1 first."
}
New-Item -ItemType Directory -Force $CacheDir | Out-Null

# 1. DXVK d3d9 from legal depot 622.
$dxvkSource = Join-Path $Depot622Dir 'bin\dxvk_d3d9.dll'
if (!(Test-Path $dxvkSource)) {
    throw "depot 622 dxvk_d3d9.dll not found at $dxvkSource - run tools\download_depots.ps1 first."
}
Copy-Item $dxvkSource (Join-Path $RuntimeDir 'd3d9.dll') -Force
Copy-Item $dxvkSource (Join-Path $RuntimeDir 'bin\d3d9.dll') -Force
Write-Output 'Installed depot 622 dxvk_d3d9.dll as d3d9.dll (runtime root and bin).'

# 2. 32-bit Vulkan loader from the official Electron win32-ia32 zip (MIT).
$electronZip = Get-PinnedFile -Path (Join-Path $CacheDir 'electron-v38.2.0-win32-ia32.zip') -Url $electronUrl -Sha256 $electronSha256
Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip = [System.IO.Compression.ZipFile]::OpenRead($electronZip)
try {
    $entry = $zip.Entries | Where-Object { $_.FullName -eq 'vulkan-1.dll' } | Select-Object -First 1
    if (!$entry) { throw 'vulkan-1.dll not found inside Electron archive.' }
    [System.IO.Compression.ZipFileExtensions]::ExtractToFile($entry, (Join-Path $RuntimeDir 'vulkan-1.dll'), $true)
    # Note: the Electron zip also ships d3dcompiler_47.dll, but it is deliberately
    # not installed. Import analysis of both depot dxvk_d3d9.dll and the rebuilt
    # shaderapidx9.dll shows no dependency on it, and a runtime probe (file
    # deletion succeeds while the game is running) confirmed the game never
    # loads it. Earlier boot failures without it were coincidental Lavapipe
    # crashes, not a missing dependency.
} finally {
    $zip.Dispose()
}
Write-Output 'Installed 32-bit vulkan-1.dll loader from Electron v38.2.0 win32-ia32.'

# 3. Mesa Lavapipe x86 software Vulkan ICD (MIT-licensed Mesa).
if (!(Test-Path $SevenZip)) {
    throw "7-Zip not found at $SevenZip - install 7-Zip or pass -SevenZip."
}
$mesa7z = Get-PinnedFile -Path (Join-Path $CacheDir 'mesa-lavapipe-x86-26.3.1.7z') -Url $mesaUrl -Sha256 $mesaSha256
$extractDir = Join-Path $CacheDir 'mesa-lavapipe-x86'
if (!(Test-Path (Join-Path $extractDir 'vulkan_lvp.dll'))) {
    New-Item -ItemType Directory -Force $extractDir | Out-Null
    & $SevenZip x $mesa7z "-o$extractDir" -y | Out-Null
    if ($LASTEXITCODE -ne 0) { throw "7-Zip extraction failed with exit code $LASTEXITCODE" }
}
Copy-Item (Join-Path $extractDir 'vulkan_lvp.dll') (Join-Path $RuntimeDir 'vulkan_lvp.dll') -Force
Copy-Item (Join-Path $extractDir 'lvp_icd.i686.json') (Join-Path $RuntimeDir 'lvp_icd.i686.json') -Force
Write-Output 'Installed Mesa 26.3.1 Lavapipe x86 software Vulkan ICD.'

# 4. Launcher that points the loader at Lavapipe before starting the game.
$launcherPath = Join-Path $RuntimeDir 'launch_portal2_software.cmd'
$launcher = @"
@echo off
set "VK_ICD_FILENAMES=%~dp0lvp_icd.i686.json"
"%~dp0portal2.exe" -game portal2 -novid -nocrashdialog -console -condebug -dev %*
"@
Set-Content -Path $launcherPath -Value $launcher -Encoding ASCII
Write-Output "Wrote $launcherPath"

foreach ($name in @('d3d9.dll', 'vulkan-1.dll', 'vulkan_lvp.dll', 'lvp_icd.i686.json')) {
    $file = Get-Item (Join-Path $RuntimeDir $name)
    Write-Output ("{0}  {1} bytes  sha256 {2}" -f $name, $file.Length, (Get-FileHash $file.FullName -Algorithm SHA256).Hash)
}
Write-Output 'Software renderer installation complete.'
$global:LASTEXITCODE = 0
