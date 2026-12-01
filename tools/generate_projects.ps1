param(
    [Parameter(Mandatory=$true)]
    [string]$SourceRoot,

    [ValidateSet('2013', '2012', '2010', '2005')]
    [string]$VisualStudioVersion = '2013',

    [string]$GroupName = 'game',
    [string]$SolutionName = 'game',
    [string[]]$ProjectName = @()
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
    $vpcArgs = @("/$VisualStudioVersion", '/portal2', '/f', '/mksln', $SolutionName)
    if ($GroupName) {
        $vpcArgs += "+$GroupName"
    }
    foreach ($projectName in $ProjectName) {
        $vpcArgs += "+$projectName"
    }
    if ($ProjectName.Count -eq 0) {
        $vpcArgs += @('-vjobs', '-missionchooser', '-engine_xlsp', '-p2map_publish',
            '-puzzlemaker', '-puzzlemaker_lib', '-puzzlemaker_dll', '-simdtest')
    }
    & $vpcExe @vpcArgs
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
    $updated = $text
    if ($updated -notmatch '<PlatformToolset>') {
        $updated = $updated -replace '<ConfigurationType>', "<PlatformToolset>$toolset</PlatformToolset>`r`n    <ConfigurationType>"
    }

    # Express editions do not install MFC/afxres.h.  Give resource compilation
    # the public overlay directory, which carries a minimal afxres.h shim.
    $resourceInclude = Join-Path $SourceRoot 'public'
    if ($updated -match '<ResourceCompile>' -and $updated -notmatch [regex]::Escape($resourceInclude)) {
        $updated = $updated -replace '<ResourceCompile>', "<ResourceCompile>`r`n      <AdditionalIncludeDirectories>$resourceInclude;%(AdditionalIncludeDirectories)</AdditionalIncludeDirectories>"
    }

    if ($updated -ne $text) {
        [System.IO.File]::WriteAllText($project.FullName, $updated)
        $stamped++
    }
}

# VPC 2010/2013 solution output omits the Global solution-configuration
# sections. MSBuild accepts that malformed file as an empty no-op solution, so
# add the standard Win32 Debug/Release mappings explicitly.
$solutionText = [System.IO.File]::ReadAllText($solutionPath)
if ($solutionText -notmatch '(?m)^Global\r?$') {
    $builder = New-Object System.Text.StringBuilder
    [void]$builder.AppendLine('Global')
    [void]$builder.AppendLine("`tGlobalSection(SolutionConfigurationPlatforms) = preSolution")
    [void]$builder.AppendLine("`t`tDebug|Win32 = Debug|Win32")
    [void]$builder.AppendLine("`t`tRelease|Win32 = Release|Win32")
    [void]$builder.AppendLine("`tEndGlobalSection")
    [void]$builder.AppendLine("`tGlobalSection(ProjectConfigurationPlatforms) = postSolution")
    foreach ($match in [regex]::Matches($solutionText, '(?m)^Project\("\{[^}]+\}"\) = "[^"]+", "[^"]+", "(\{[^}]+\})"')) {
        $guid = $match.Groups[1].Value
        foreach ($configuration in @('Debug|Win32', 'Release|Win32')) {
            [void]$builder.AppendLine("`t`t$guid.$configuration.ActiveCfg = $configuration")
            [void]$builder.AppendLine("`t`t$guid.$configuration.Build.0 = $configuration")
        }
    }
    [void]$builder.AppendLine("`tEndGlobalSection")
    [void]$builder.AppendLine("`tGlobalSection(SolutionProperties) = preSolution")
    [void]$builder.AppendLine("`t`tHideSolutionNode = FALSE")
    [void]$builder.AppendLine("`tEndGlobalSection")
    [void]$builder.AppendLine('EndGlobal')
    [System.IO.File]::AppendAllText($solutionPath, $builder.ToString())
}

$runtimeRoot = Join-Path (Split-Path $SourceRoot -Parent) 'game'
foreach ($relativeOutputDir in @('bin', 'portal2\bin', 'portal2\bin\gc')) {
    New-Item -ItemType Directory -Force (Join-Path $runtimeRoot $relativeOutputDir) | Out-Null
}

Write-Host "Generated $solutionPath (stamped $stamped project(s) with PlatformToolset $toolset)"
