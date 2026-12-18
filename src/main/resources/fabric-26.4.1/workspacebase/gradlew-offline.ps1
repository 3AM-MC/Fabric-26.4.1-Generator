# Gradle helper for generated MCreator Fabric projects.
#
# Purpose: run a build without depending on a global Gradle installation and without
# touching the wrapper's checked-in distribution URL. Everything local lives in
# .gradle-offline/ inside the project folder (already git-ignored).
#
# Usage:
#   .\gradlew-offline.ps1 build
#   .\gradlew-offline.ps1 -Offline runClient
#   .\gradlew-offline.ps1 -GradleZip D:\downloads\gradle-9.9.3-bin.zip build
#
# Gradle distribution lookup order:
#   1. -GradleZip
#   2. MCREATOR_GRADLE_ZIP environment variable
#   3. gradle-*-bin.zip in the project folder
#   4. gradle-*-bin.zip in the parent folder
#   5. the checked-in wrapper (plain .\gradlew.bat), as a last resort
#
# GRADLE_USER_HOME points at .gradle-offline\gradle-user-home unless it is already set.
#
# Arguments are parsed manually so a bare Gradle task name (e.g. "build") is never
# mistaken for the value of -GradleZip, no matter which PowerShell version runs this.

$ErrorActionPreference = 'Stop'

$GradleZip = ''
$Offline = $false
$GradleArgs = New-Object System.Collections.Generic.List[string]

for ($i = 0; $i -lt $args.Count; $i++) {
    $arg = [string]$args[$i]

    if ($arg -eq '-GradleZip') {
        if ($i + 1 -lt $args.Count) {
            $i++
            $GradleZip = [string]$args[$i]
            continue
        }
        throw '-GradleZip needs the path of a gradle-*-bin.zip file'
    }

    if ($arg -like '-GradleZip=*') {
        $GradleZip = $arg.Substring($arg.IndexOf('=') + 1).Trim('"')
        continue
    }

    if ($arg -eq '-Offline' -or $arg -eq '--offline') {
        $Offline = $true
        $GradleArgs.Add('--offline')
        continue
    }

    $GradleArgs.Add($arg)
}

$root = if ($PSScriptRoot) { $PSScriptRoot } else { (Get-Location).Path }
$stateDir = Join-Path $root '.gradle-offline'
$distDir = Join-Path $stateDir 'gradle-dist'

function Resolve-GradleZip {
    param([string]$Explicit)

    if ($Explicit) {
        if (-not (Test-Path -LiteralPath $Explicit)) {
            throw "Gradle distribution not found: $Explicit"
        }
        return (Resolve-Path -LiteralPath $Explicit).Path
    }

    if ($env:MCREATOR_GRADLE_ZIP -and (Test-Path -LiteralPath $env:MCREATOR_GRADLE_ZIP)) {
        return (Resolve-Path -LiteralPath $env:MCREATOR_GRADLE_ZIP).Path
    }

    foreach ($dir in @($root, (Split-Path -Parent $root))) {
        if (-not $dir -or -not (Test-Path -LiteralPath $dir)) { continue }
        $found = Get-ChildItem -LiteralPath $dir -Filter 'gradle-*-bin.zip' -File -ErrorAction SilentlyContinue |
            Sort-Object Name -Descending | Select-Object -First 1
        if ($found) { return $found.FullName }
    }

    return $null
}

function Show-JavaInfo {
    if (-not $env:JAVA_HOME) {
        Write-Host '[java] JAVA_HOME is not set; Gradle will use the java executable from PATH.' -ForegroundColor Yellow
        return
    }

    $javac = Join-Path $env:JAVA_HOME 'bin\javac.exe'
    if (-not (Test-Path -LiteralPath $javac)) {
        Write-Host "[java] JAVA_HOME has no javac: $javac" -ForegroundColor Yellow
        return
    }

    $version = ''
    try {
        $version = ((& $javac -version 2>&1) -join ' ').Trim()
    } catch {
        Write-Host "[java] could not query javac: $($_.Exception.Message)" -ForegroundColor Yellow
        return
    }

    if (-not $version) {
        Write-Host "[java] javac did not report a version" -ForegroundColor Yellow
        return
    }

    Write-Host "[java] $version"
    if ($version -notmatch '25') {
        Write-Host '[java] This project targets Java 25; pick a Java 25 JDK as JAVA_HOME.' -ForegroundColor Yellow
    }
}

function Find-GradleLauncher {
    param([string]$BaseDir)

    $direct = Join-Path $BaseDir 'bin\gradle.bat'
    if (Test-Path -LiteralPath $direct) { return $direct }

    $nested = Get-ChildItem -LiteralPath $BaseDir -Directory -ErrorAction SilentlyContinue |
        Sort-Object Name -Descending | Select-Object -First 1
    if ($nested) {
        $candidate = Join-Path $nested.FullName 'bin\gradle.bat'
        if (Test-Path -LiteralPath $candidate) { return $candidate }
    }

    return $null
}

function Get-GradleLauncher {
    param([string]$Zip)

    if (-not $Zip) { return $null }

    $existing = Find-GradleLauncher -BaseDir $distDir
    if ($existing) { return $existing }

    if (-not (Test-Path -LiteralPath $distDir)) {
        New-Item -ItemType Directory -Path $distDir -Force | Out-Null
    }

    Write-Host "[gradle] extracting $Zip"
    Get-ChildItem -LiteralPath $distDir -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force
    try {
        Add-Type -AssemblyName System.IO.Compression.FileSystem -ErrorAction Stop
        [System.IO.Compression.ZipFile]::ExtractToDirectory($Zip, $distDir)
    } catch {
        Expand-Archive -LiteralPath $Zip -DestinationPath $distDir -ErrorAction Stop
    }

    return (Find-GradleLauncher -BaseDir $distDir)
}

# --- environment -----------------------------------------------------------

if (-not $env:GRADLE_USER_HOME) {
    $home = Join-Path $stateDir 'gradle-user-home'
    $env:GRADLE_USER_HOME = $home
    Write-Host "[env] GRADLE_USER_HOME=$home"
} else {
    Write-Host "[env] GRADLE_USER_HOME=$env:GRADLE_USER_HOME (inherited)"
}

Show-JavaInfo

if ($GradleArgs.Count -eq 0) {
    $GradleArgs.Add('build')
}

$arguments = @('--project-dir', $root) + $GradleArgs.ToArray()

# --- run -------------------------------------------------------------------

$zip = Resolve-GradleZip -Explicit $GradleZip
$launcher = Get-GradleLauncher -Zip $zip

if ($launcher) {
    Write-Host "[gradle] $launcher"
    & $launcher @arguments
} else {
    Write-Host '[gradle] no local distribution found; using the checked-in wrapper.' -ForegroundColor Yellow
    Write-Host '[gradle] set MCREATOR_GRADLE_ZIP to a local gradle-*-bin.zip to avoid downloads.' -ForegroundColor Yellow
    $wrapper = Join-Path $root 'gradlew.bat'
    if (-not (Test-Path -LiteralPath $wrapper)) {
        throw "Neither a local Gradle distribution nor gradlew.bat was found in $root"
    }
    & $wrapper @arguments
}

exit $LASTEXITCODE
