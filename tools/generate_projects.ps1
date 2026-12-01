param(
    [Parameter(Mandatory=$true)]
    [string]$SourceRoot,

    [ValidateSet('2013', '2012', '2010', '2005')]
    [string]$VisualStudioVersion = '2013',

    [string]$GroupName = 'game',
    [string]$SolutionName = 'game'
)

$ErrorActionPreference = 'Stop'

$SourceRoot = (Resolve-Path $SourceRoot).Path
$vpcExe = Join-Path $SourceRoot 'devtools\bin\vpc.exe'
if (!(Test-Path $vpcExe)) {
    throw "VPC executable not found: $vpcExe"
}

Push-Location $SourceRoot
try {
    $env:VALVE_NO_AUTO_P4 = '1'
    & $vpcExe "/$VisualStudioVersion" /portal2 /f /mksln $SolutionName "+$GroupName" `
        -vjobs -missionchooser -engine_xlsp -p2map_publish `
        -puzzlemaker -puzzlemaker_lib -puzzlemaker_dll -simdtest
    if ($LASTEXITCODE -ne 0) {
        throw "vpc.exe exited with code $LASTEXITCODE"
    }
}
finally {
    Pop-Location
}

$solutionPath = Join-Path $SourceRoot "$SolutionName.sln"
if (!(Test-Path $solutionPath)) {
    throw "VPC reported success but did not create $solutionPath"
}

Write-Host "Generated $solutionPath"
