param(
    [Parameter(Mandatory=$true)]
    [string]$SourceRoot,

    [ValidateSet('2013', '2012', '2010')]
    [string]$VisualStudioVersion = '2010',

    [string]$Configuration = 'Release',
    [string]$Platform = 'Win32',
    [string]$Target = 'Build',

    [string[]]$Projects = @(
        'tier0\tier0.vcxproj',
        'tier1\tier1.vcxproj',
        'vstdlib\vstdlib.vcxproj',
        'interfaces\interfaces.vcxproj',
        'mathlib\mathlib.vcxproj',
        'tier2\tier2.vcxproj',
        'tier3\tier3.vcxproj',
        'bitmap\bitmap.vcxproj',
        'utils\jpeglib\jpeglib.vcxproj',
        'utils\lzma\lzma.vcxproj',
        'utils\bzip2\bzip2.vcxproj',
        'ivp\havana\havok\hk_base\hk_base.vcxproj',
        'ivp\havana\havok\hk_math\hk_math.vcxproj',
        'ivp\havana\havana_constraints.vcxproj',
        'ivp\ivp_compact_builder\ivp_compactbuilder.vcxproj',
        'ivp\ivp_physics\ivp_physics.vcxproj',
        'responserules\runtime\responserules_runtime.vcxproj',
        'vphysics\vphysics.vcxproj'
    ),

    [string]$LogRoot
)

$ErrorActionPreference = 'Stop'
$SourceRoot = (Resolve-Path $SourceRoot).Path
if (!$LogRoot) {
    $LogRoot = Join-Path $SourceRoot 'build-logs'
}
New-Item -ItemType Directory -Force $LogRoot | Out-Null

$msbuild = switch ($VisualStudioVersion) {
    '2010' { Join-Path $env:windir 'Microsoft.NET\Framework\v4.0.30319\MSBuild.exe' }
    '2012' { Join-Path ${env:ProgramFiles(x86)} 'MSBuild\12.0\Bin\MSBuild.exe' }
    '2013' { Join-Path ${env:ProgramFiles(x86)} 'MSBuild\12.0\Bin\MSBuild.exe' }
}
if (!(Test-Path $msbuild)) {
    throw "MSBuild for Visual Studio $VisualStudioVersion not found: $msbuild"
}

$env:VALVE_NO_AUTO_P4 = '1'
$index = 0
foreach ($relativeProject in $Projects) {
    $index++
    $projectPath = Join-Path $SourceRoot $relativeProject
    if (!(Test-Path $projectPath)) {
        throw "Project not found: $projectPath"
    }

    $logName = ($relativeProject -replace '[\\/]', '_') -replace '\.vcxproj$', ''
    $logPath = Join-Path $LogRoot "$logName.log"
    Write-Host "[$index/$($Projects.Count)] $relativeProject"
    & $msbuild $projectPath "/t:$Target" "/p:Configuration=$Configuration" "/p:Platform=$Platform" /m /v:m /fileLogger "/flp:logfile=$logPath"
    if ($LASTEXITCODE -ne 0) {
        Write-Host "First errors from ${logPath}:"
        Select-String -Path $logPath -Pattern 'error ' | Select-Object -First 20 | ForEach-Object { $_.Line.Trim() }
        throw "Build failed for $relativeProject with exit code $LASTEXITCODE"
    }
}

Write-Host "Built $($Projects.Count) project(s); logs: $LogRoot"
