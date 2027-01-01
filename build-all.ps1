param(
    [string]$Java21Home = $env:JAVA21_HOME,
    [string]$Java25Home = $env:JAVA25_HOME,
    [switch]$SkipBuild
)

$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$releaseDir = Join-Path $root 'releases'
New-Item -ItemType Directory -Force -Path $releaseDir | Out-Null

$targets = @(
    @{ Project='multiloader/fabric/mc1_20_1'; Family='fabric'; Java=21; Jar='become_a_spider-1.20.1-fabric-quilt-1.0.0.jar'; Release='become_a_spider-1.20.1-fabric-quilt-1.0.0.jar' },
    @{ Project='multiloader/fabric/mc1_21_1'; Family='fabric'; Java=21; Jar='become_a_spider-1.21.1-fabric-quilt-1.0.0.jar'; Release='become_a_spider-1.21.1-fabric-quilt-1.0.0.jar' },
    @{ Project='multiloader/fabric/mc1_21_8'; Family='fabric'; Java=21; Jar='become_a_spider-1.21.8-fabric-quilt-1.0.0.jar'; Release='become_a_spider-1.21.8-fabric-quilt-1.0.0.jar' },
    @{ Project='multiloader/fabric/mc1_21_11'; Family='fabric'; Java=21; Jar='become_a_spider-1.21.11-fabric-quilt-1.0.0.jar'; Release='become_a_spider-1.21.11-fabric-quilt-1.0.0.jar' },
    @{ Project='multiloader/fabric/mc26_1_2'; Family='fabric'; Java=25; Jar='become_a_spider-26.1.2-fabric-quilt-1.0.0.jar'; Release='become_a_spider-26.1.2-fabric-quilt-1.0.0.jar' },
    @{ Project='multiloader/fabric/mc26_2'; Family='fabric'; Java=25; Jar='become_a_spider-26.2-fabric-quilt-1.0.0.jar'; Release='become_a_spider-26.2-fabric-quilt-1.0.0.jar' },
    @{ Project='multiloader/fabric/mc26_3'; Family='fabric'; Java=25; Jar='become_a_spider-26.3-fabric-quilt-1.0.0.jar'; Release='become_a_spider-26.3-fabric-quilt-1.0.0.jar' },
    @{ Project='multiloader/fabric/mc26_4'; Family='fabric'; Java=25; Jar='become_a_spider-26.4-fabric-quilt-1.0.0.jar'; Release='become_a_spider-26.4-fabric-quilt-1.0.0.jar' },
    @{ Project='multiloader/fabric/mc26_4_1'; Family='fabric'; Java=25; Jar='become_a_spider-26.4.1-fabric-quilt-1.0.0.jar'; Release='become_a_spider-26.4.1-fabric-quilt-1.0.0.jar' },
    @{ Project='multiloader/neoforge/mc1_21_1'; Family='neoforge'; Java=21; Jar='become_a_spider-1.0.0.jar'; Release='become_a_spider-1.21.1-neoforge-1.0.0.jar' },
    @{ Project='multiloader/neoforge/mc1_21_8'; Family='neoforge'; Java=21; Jar='become_a_spider-1.0.0.jar'; Release='become_a_spider-1.21.8-neoforge-1.0.0.jar' },
    @{ Project='multiloader/neoforge/mc1_21_11'; Family='neoforge'; Java=21; Jar='become_a_spider-1.0.0.jar'; Release='become_a_spider-1.21.11-neoforge-1.0.0.jar' },
    @{ Project='multiloader/neoforge/mc26_1_2'; Family='neoforge'; Java=25; Jar='become_a_spider-1.0.0.jar'; Release='become_a_spider-26.1.2-neoforge-1.0.0.jar' },
    @{ Project='multiloader/neoforge/mc26_2'; Family='neoforge'; Java=25; Jar='become_a_spider-1.0.0.jar'; Release='become_a_spider-26.2-neoforge-1.0.0.jar' },
    @{ Project='multiloader/neoforge/mc26_3'; Family='neoforge'; Java=25; Jar='become_a_spider-1.0.0.jar'; Release='become_a_spider-26.3-neoforge-1.0.0.jar' },
    @{ Project='multiloader/neoforge/mc26_4'; Family='neoforge'; Java=25; Jar='become_a_spider-1.0.0.jar'; Release='become_a_spider-26.4-neoforge-1.0.0.jar' },
    @{ Project='multiloader/neoforge/mc26_4_1'; Family='neoforge'; Java=25; Jar='become_a_spider-1.0.0.jar'; Release='become_a_spider-26.4.1-neoforge-1.0.0.jar' },
    @{ Project='multiloader/forge/mc1_20_1'; Family='forge'; Java=21; Jar='become_a_spider-1.0.0.jar'; Release='become_a_spider-1.20.1-forge-neoforge-1.0.0.jar' },
    @{ Project='multiloader/forge/mc1_21_1'; Family='forge'; Java=21; Jar='become_a_spider-1.21.1-forge-1.0.0.jar'; Release='become_a_spider-1.21.1-forge-1.0.0.jar' },
    @{ Project='multiloader/forge/mc1_21_8'; Family='forge'; Java=21; Jar='become_a_spider-1.21.8-forge-1.0.0.jar'; Release='become_a_spider-1.21.8-forge-1.0.0.jar' },
    @{ Project='multiloader/forge/mc1_21_11'; Family='forge'; Java=21; Jar='become_a_spider-1.21.11-forge-1.0.0.jar'; Release='become_a_spider-1.21.11-forge-1.0.0.jar' },
    @{ Project='multiloader/forge/mc26_1_2'; Family='forge'; Java=25; Jar='become_a_spider-26.1.2-forge-1.0.0.jar'; Release='become_a_spider-26.1.2-forge-1.0.0.jar' },
    @{ Project='multiloader/forge/mc26_2'; Family='forge'; Java=25; Jar='become_a_spider-26.2-forge-1.0.0.jar'; Release='become_a_spider-26.2-forge-1.0.0.jar' },
    @{ Project='multiloader/forge/mc26_3'; Family='forge'; Java=25; Jar='become_a_spider-26.3-forge-1.0.0.jar'; Release='become_a_spider-26.3-forge-1.0.0.jar' },
    @{ Project='multiloader/forge/mc26_4'; Family='forge'; Java=25; Jar='become_a_spider-26.4-forge-1.0.0.jar'; Release='become_a_spider-26.4-forge-1.0.0.jar' },
    @{ Project='multiloader/forge/mc26_4_1'; Family='forge'; Java=25; Jar='become_a_spider-26.4.1-forge-1.0.0.jar'; Release='become_a_spider-26.4.1-forge-1.0.0.jar' }
)

function Find-CachedJdk([int]$major) {
    $jdkRoot = Join-Path ([Environment]::GetFolderPath('UserProfile')) '.gradle/jdks'
    foreach ($directory in Get-ChildItem -Path $jdkRoot -Directory -Filter "*$major*" -ErrorAction SilentlyContinue) {
        foreach ($candidate in @($directory) + @(Get-ChildItem -LiteralPath $directory.FullName -Directory)) {
            if (Test-Path -LiteralPath (Join-Path $candidate.FullName 'bin/java.exe')) {
                return $candidate.FullName
            }
        }
    }
    return $null
}

if (-not $Java21Home) {
    $releaseFile = if ($env:JAVA_HOME) { Join-Path $env:JAVA_HOME 'release' }
    if ($releaseFile -and (Test-Path -LiteralPath $releaseFile) -and
        (Select-String -LiteralPath $releaseFile -Pattern '^JAVA_VERSION="21' -Quiet)) {
        $Java21Home = $env:JAVA_HOME
    } else {
        $Java21Home = Find-CachedJdk 21
    }
}
if (-not $Java25Home) {
    $Java25Home = Find-CachedJdk 25
}

foreach ($target in $targets) {
    $projectDir = Join-Path $root $target.Project

    if (-not $SkipBuild) {
        Write-Host "Building $($target.Release)..."
        $javaHome = if ($target.Java -eq 25) { $Java25Home } else { $Java21Home }
        if (-not $javaHome) {
            throw "A Java $($target.Java) JDK is required. Pass -Java$($target.Java)Home or set JAVA$($target.Java)_HOME."
        }
        $java = Join-Path $javaHome 'bin/java.exe'
        $wrapperJar = if ($target.Family -eq 'fabric' -and $target.Java -eq 21) {
            Join-Path $root 'gradle/wrapper/gradle-wrapper.jar'
        } else {
            Join-Path $projectDir 'gradle/wrapper/gradle-wrapper.jar'
        }
        $previousErrorAction = $ErrorActionPreference
        $ErrorActionPreference = 'Continue'
        try {
            & $java -cp $wrapperJar org.gradle.wrapper.GradleWrapperMain -p $projectDir build
        } finally {
            $ErrorActionPreference = $previousErrorAction
        }

        if ($LASTEXITCODE -ne 0) {
            throw "Build failed for $($target.Release)."
        }
    }

    $sourceJar = Join-Path $projectDir "build/libs/$($target.Jar)"
    Copy-Item -LiteralPath $sourceJar -Destination (Join-Path $releaseDir $target.Release) -Force
}

Write-Host "Collected $($targets.Count) release JARs in $releaseDir"
