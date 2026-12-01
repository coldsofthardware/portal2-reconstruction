param(
    [Parameter(Mandatory=$true)]
    [string]$SteamUserName,

    [string]$SteamCmdDir = (Join-Path (Split-Path $PSScriptRoot -Parent) 'steamcmd')
)

$ErrorActionPreference = 'Stop'

$steamCmdExe = Join-Path $SteamCmdDir 'steamcmd.exe'
if (!(Test-Path $steamCmdExe)) {
    New-Item -ItemType Directory -Force -Path $SteamCmdDir | Out-Null
    $zipPath = Join-Path $SteamCmdDir 'steamcmd.zip'
    Invoke-WebRequest -Uri 'https://steamcdn-a.akamaihd.net/client/installer/steamcmd.zip' -OutFile $zipPath
    Expand-Archive -Force -Path $zipPath -DestinationPath $SteamCmdDir
    Remove-Item $zipPath
}

$steamCmdExe = (Resolve-Path $steamCmdExe).Path

# SteamCMD may prompt for the password or Steam Guard on first use. That prompt
# must be answered interactively; do not put credentials in this script or in
# command-line arguments.
$steamCmdArgs = @(
    '+@sSteamCmdForcePlatformType', 'windows',
    '+login', $SteamUserName,
    '+download_depot', '620', '621', '4599777261270266522',
    '+download_depot', '620', '622', '2202889899553513457',
    '+download_depot', '620', '624', '3651103799462409440',
    '+download_depot', '629', '629', '780654472080164614',
    '+quit'
)

& $steamCmdExe @steamCmdArgs
if ($LASTEXITCODE -ne 0) {
    throw "steamcmd exited with code $LASTEXITCODE"
}

$contentRoot = Join-Path $SteamCmdDir 'steamapps\content'
Write-Host "Depot download complete. Expected content roots:"
Write-Host "  $(Join-Path $contentRoot 'app_620\depot_621')"
Write-Host "  $(Join-Path $contentRoot 'app_620\depot_622')"
Write-Host "  $(Join-Path $contentRoot 'app_620\depot_624')"
Write-Host "  $(Join-Path $contentRoot 'app_629\depot_629')"
