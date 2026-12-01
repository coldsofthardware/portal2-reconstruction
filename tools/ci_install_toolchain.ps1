# Downloads, hash-verifies, and silently installs Visual C++ 2010 Express
# (MSVC 10.0 / v100), the proven toolchain for the Windows reconstruction.
#
# Source: Internet Archive item `visual_studio_2010_express`, file
# `en_visual_studio_2010_vc_express_x86_dvd_75fbb2e1.iso`
# Size:   416,380,928 bytes
# SHA256: 75252dd4464c5e1f67886215262c6a401f0e5653a6880813f034acfd64f9a946
#
# The ISO is the archived copy of Microsoft's own freely redistributable
# Express edition. Silent install command proven on the reference worker:
#   setup.exe /q /full /norestart   (exit code 0)
#
# Usage:
#   powershell -ExecutionPolicy Bypass -File tools\ci_install_toolchain.ps1 [-CacheDir D:\tctools]
#
# The script is idempotent: if MSVC 10.0 cl.exe already exists it exits 0
# without downloading anything. ISO/mount cleanup always runs.

param(
    [string]$CacheDir = (Join-Path $env:TEMP 'vc2010-express')
)

$ErrorActionPreference = 'Stop'

$isoUrl = 'https://archive.org/download/visual_studio_2010_express/en_visual_studio_2010_vc_express_x86_dvd_75fbb2e1.iso'
$isoSha256 = '75252DD4464C5E1F67886215262C6A401F0E5653A6880813F034ACFD64F9A946'
$isoSize = 416380928
$clPath = 'C:\Program Files (x86)\Microsoft Visual Studio 10.0\VC\bin\cl.exe'

if (Test-Path $clPath) {
    Write-Output "MSVC 10.0 already installed at $clPath - nothing to do."
    exit 0
}

New-Item -ItemType Directory -Force $CacheDir | Out-Null
$isoPath = Join-Path $CacheDir 'en_visual_studio_2010_vc_express_x86_dvd_75fbb2e1.iso'

try {
    if (!(Test-Path $isoPath)) {
        Write-Output "Downloading Visual C++ 2010 Express ISO ($isoSize bytes)..."
        Invoke-WebRequest -Uri $isoUrl -OutFile $isoPath -UseBasicParsing
    }
    $hash = (Get-FileHash $isoPath -Algorithm SHA256).Hash
    if ($hash -ne $isoSha256) {
        throw "ISO hash mismatch: expected $isoSha256, got $hash. Refusing to install."
    }
    Write-Output "ISO hash verified: $hash"

    Write-Output 'Mounting ISO...'
    $mounted = Mount-DiskImage -ImagePath $isoPath -PassThru
    $driveLetter = ($mounted | Get-Volume).DriveLetter
    if (!$driveLetter) { throw 'ISO mounted but no drive letter assigned.' }
    $setupExe = "${driveLetter}:\setup.exe"
    if (!(Test-Path $setupExe)) { throw "setup.exe not found at $setupExe" }

    Write-Output "Running silent install: $setupExe /q /full /norestart"
    $proc = Start-Process -FilePath $setupExe -ArgumentList '/q', '/full', '/norestart' -Wait -PassThru
    Write-Output "setup.exe exit code: $($proc.ExitCode)"
    if ($proc.ExitCode -ne 0 -and $proc.ExitCode -ne 3010) {
        throw "Silent install failed with exit code $($proc.ExitCode)"
    }

    Dismount-DiskImage -ImagePath $isoPath | Out-Null
    Write-Output 'ISO dismounted.'

    if (!(Test-Path $clPath)) {
        throw "Install reported success but $clPath is missing."
    }
    $clVersion = (& $clPath 2>&1 | Select-Object -First 1)
    Write-Output "MSVC 10.0 installed: $clVersion"
    exit 0
} finally {
    # Belt-and-braces cleanup: never leave the ISO mounted or multi-hundred-MB
    # payloads behind on an ephemeral runner.
    try { Dismount-DiskImage -ImagePath $isoPath -ErrorAction SilentlyContinue | Out-Null } catch {}
}
