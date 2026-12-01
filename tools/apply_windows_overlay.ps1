param(
    [Parameter(Mandatory=$true)]
    [string]$SourceRoot,

    [string]$OverlayRoot = (Join-Path $PSScriptRoot '..\windows-overlay')
)

$ErrorActionPreference = 'Stop'

$SourceRoot = (Resolve-Path $SourceRoot).Path
$OverlayRoot = (Resolve-Path $OverlayRoot).Path

if (!(Test-Path (Join-Path $SourceRoot 'vpc_scripts\projects.vgc'))) {
    throw "SourceRoot does not look like the Portal 2 source tree: $SourceRoot"
}

$files = Get-ChildItem -Path $OverlayRoot -Recurse -File | Where-Object { $_.Name -ne 'MANIFEST.txt' }
$copied = 0

foreach ($file in $files) {
    $relative = $file.FullName.Substring($OverlayRoot.Length).TrimStart('\', '/')
    $destination = Join-Path $SourceRoot $relative
    $destinationDir = Split-Path $destination -Parent
    if (!(Test-Path $destinationDir)) {
        New-Item -ItemType Directory -Force -Path $destinationDir | Out-Null
    }
    Copy-Item -Force -Path $file.FullName -Destination $destination
    $copied++
}

Write-Host "Applied $copied Windows overlay files to $SourceRoot"
