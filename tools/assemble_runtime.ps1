param(
    [string]$SteamCmdDir = (Join-Path (Split-Path $PSScriptRoot -Parent) 'steamcmd'),
    [string]$RuntimeDir = (Join-Path (Split-Path $PSScriptRoot -Parent) 'runtime'),
    [string]$BuildRuntimeDir = (Join-Path (Split-Path (Split-Path $PSScriptRoot -Parent) -Parent) 'game'),
    [string]$InventoryPath = (Join-Path (Split-Path $PSScriptRoot -Parent) 'runtime-provenance.csv')
)

$ErrorActionPreference = 'Stop'

function Copy-Tree {
    param([string]$Source, [string]$Destination)
    & robocopy.exe $Source $Destination /E /NFL /NDL /NJH /NJS /NC /NS | Out-Null
    if ($LASTEXITCODE -ge 8) {
        throw "robocopy failed copying $Source to $Destination with code $LASTEXITCODE"
    }
}

function Get-Sha256OrEmpty {
    param([string]$Path)
    if (Test-Path $Path) {
        return (Get-FileHash -Algorithm SHA256 $Path).Hash.ToLowerInvariant()
    }
    return ''
}

$repoRoot = Split-Path $PSScriptRoot -Parent
$SteamCmdDir = (Resolve-Path $SteamCmdDir).Path
$depot621 = Join-Path $SteamCmdDir 'steamapps\content\app_620\depot_621'
$depot622 = Join-Path $SteamCmdDir 'steamapps\content\app_620\depot_622'
foreach ($required in @($depot621, $depot622, $BuildRuntimeDir)) {
    if (!(Test-Path $required)) {
        throw "Required input directory missing: $required"
    }
}

$markerPath = Join-Path $RuntimeDir '.portal2-reconstruction-runtime'
if (Test-Path $RuntimeDir) {
    if (!(Test-Path $markerPath)) {
        throw "Refusing to replace unmarked runtime directory: $RuntimeDir"
    }
    Remove-Item $RuntimeDir -Recurse -Force
}
New-Item -ItemType Directory -Force $RuntimeDir | Out-Null
New-Item -ItemType File -Force $markerPath | Out-Null

# Depot 621 is the content/runtime base. Depot 622 supplies Windows support
# binaries. Depot 624 is intentionally not copied here: it is a comparison
# reference only because client/server/matchmaking are locally rebuilt.
Copy-Tree $depot621 $RuntimeDir
Copy-Tree $depot622 $RuntimeDir

$BuildRuntimeDir = (Resolve-Path $BuildRuntimeDir).Path
$RuntimeDir = (Resolve-Path $RuntimeDir).Path
$localFiles = @{}
foreach ($file in Get-ChildItem $BuildRuntimeDir -Recurse -File | Where-Object { $_.Extension -in '.exe', '.dll' }) {
    $relative = $file.FullName.Substring($BuildRuntimeDir.Length + 1)
    $destination = Join-Path $RuntimeDir $relative
    New-Item -ItemType Directory -Force (Split-Path $destination -Parent) | Out-Null
    Copy-Item $file.FullName $destination -Force
    $localFiles[$relative.Replace('/', '\')] = $true
}

$rows = New-Object System.Collections.Generic.List[object]
foreach ($file in Get-ChildItem $RuntimeDir -Recurse -File | Where-Object { $_.Extension -in '.exe', '.dll' } | Sort-Object FullName) {
    $relative = $file.FullName.Substring($RuntimeDir.Length + 1)
    $normalized = $relative.Replace('/', '\')
    $finalHash = (Get-FileHash -Algorithm SHA256 $file.FullName).Hash.ToLowerInvariant()
    $provenance = 'unknown'
    if ($localFiles.ContainsKey($normalized) -and $finalHash -eq (Get-Sha256OrEmpty (Join-Path $BuildRuntimeDir $relative))) {
        $provenance = 'local-build'
    }
    elseif ($finalHash -eq (Get-Sha256OrEmpty (Join-Path $depot622 $relative))) {
        $provenance = 'depot-622'
    }
    elseif ($finalHash -eq (Get-Sha256OrEmpty (Join-Path $depot621 $relative))) {
        $provenance = 'depot-621'
    }

    $rows.Add([pscustomobject]@{
        RelativePath = $normalized
        Provenance = $provenance
        SizeBytes = $file.Length
        Sha256 = $finalHash
    })
}

$rows | Export-Csv -NoTypeInformation -Encoding UTF8 $InventoryPath
$counts = $rows | Group-Object Provenance | Sort-Object Name | ForEach-Object { "$($_.Name)=$($_.Count)" }
Write-Output "Assembled runtime at $RuntimeDir"
Write-Output "Wrote provenance inventory to $InventoryPath"
Write-Output "DLL/EXE provenance: $($counts -join ', ')"
$global:LASTEXITCODE = 0
