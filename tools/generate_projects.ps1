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

# VPC emits VS2013-format projects without an explicit PlatformToolset.
# MSBuild interprets that omission as v100, so stamp the toolset matching the
# requested project format before anyone builds the generated tree.
$toolset = @{
    '2013' = 'v120'
    '2012' = 'v110'
    '2010' = 'v100'
    '2005' = 'v80'
}[$VisualStudioVersion]
$stamped = 0
foreach ($project in Get-ChildItem -Path $SourceRoot -Recurse -Filter '*.vcxproj' -File) {
    $text = [System.IO.File]::ReadAllText($project.FullName)
    if ($text -notmatch '<PlatformToolset>') {
        $updated = $text -replace '<ConfigurationType>', "<PlatformToolset>$toolset</PlatformToolset>`r`n    <ConfigurationType>"
        if ($updated -ne $text) {
            [System.IO.File]::WriteAllText($project.FullName, $updated)
            $stamped++
        }
    }
}

Write-Host "Generated $solutionPath (stamped $stamped project(s) with PlatformToolset $toolset)"
