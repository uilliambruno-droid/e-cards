$ErrorActionPreference = 'Stop'

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$legacyTablesDir = Join-Path $scriptDir 'tables'
$legacySeedsDir = Join-Path $scriptDir 'seeds'
$legacyViewsDir = Join-Path $scriptDir 'views'
$migrationsDir = Join-Path $scriptDir 'migrations'
$tablesDir = Join-Path $migrationsDir 'tables'
$seedsDir = Join-Path $migrationsDir 'seeds'
$viewsDir = Join-Path $migrationsDir 'views'
$outputFile = Join-Path $scriptDir 'migration.sql'

New-Item -Path $migrationsDir -ItemType Directory -Force | Out-Null
New-Item -Path $tablesDir -ItemType Directory -Force | Out-Null
New-Item -Path $seedsDir -ItemType Directory -Force | Out-Null
New-Item -Path $viewsDir -ItemType Directory -Force | Out-Null

function Convert-ToVersionedMigrations {
    param (
        [Parameter(Mandatory = $true)]
        [string]$SourceDirectory,

        [Parameter(Mandatory = $true)]
        [string]$TargetDirectory,

        [Parameter(Mandatory = $true)]
        [string]$NamePrefix
    )

    if (-not (Test-Path $SourceDirectory)) {
        return
    }

    $targetFiles = Get-ChildItem -Path $TargetDirectory -Filter 'V*.sql' -File
    if ($targetFiles.Count -gt 0) {
        return
    }

    $sourceFiles = Get-ChildItem -Path $SourceDirectory -Filter '*.sql' -File | Sort-Object Name
    $index = 1

    foreach ($sourceFile in $sourceFiles) {
        $baseName = [System.IO.Path]::GetFileNameWithoutExtension($sourceFile.Name)
        $cleanName = ($baseName -replace '^[0-9]+[_-]*', '') -replace '[^a-zA-Z0-9_]+', '_'
        $version = ('{0:D3}' -f $index)
        $newName = "V$version`__$NamePrefix`_$cleanName.sql"
        $destinationPath = Join-Path $TargetDirectory $newName

        Copy-Item -Path $sourceFile.FullName -Destination $destinationPath -Force
        $index++
    }
}

Convert-ToVersionedMigrations -SourceDirectory $legacyTablesDir -TargetDirectory $tablesDir -NamePrefix 'create'
Convert-ToVersionedMigrations -SourceDirectory $legacySeedsDir -TargetDirectory $seedsDir -NamePrefix 'seed'
Convert-ToVersionedMigrations -SourceDirectory $legacyViewsDir -TargetDirectory $viewsDir -NamePrefix 'view'

if (Test-Path $outputFile) {
    Remove-Item $outputFile -Force
}

$header = @(
    '-- Auto-generated migration file'
    "-- Generated at: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
    '-- Do not edit manually; run build_migration.ps1'
    ''
)

Set-Content -Path $outputFile -Value $header -Encoding UTF8

function Append-SqlFiles {
    param (
        [Parameter(Mandatory = $true)]
        [string]$DirectoryPath,

        [Parameter(Mandatory = $true)]
        [string]$SectionTitle
    )

    if (-not (Test-Path $DirectoryPath)) {
        throw "Directory not found: $DirectoryPath"
    }

    Add-Content -Path $outputFile -Value "-- =============================="
    Add-Content -Path $outputFile -Value "-- $SectionTitle"
    Add-Content -Path $outputFile -Value "-- =============================="
    Add-Content -Path $outputFile -Value ''

    $files = Get-ChildItem -Path $DirectoryPath -Filter '*.sql' -File | Sort-Object Name

    foreach ($file in $files) {
        Add-Content -Path $outputFile -Value "-- Begin: $($file.Name)"
        Get-Content -Path $file.FullName | Add-Content -Path $outputFile
        Add-Content -Path $outputFile -Value ''
        Add-Content -Path $outputFile -Value "-- End: $($file.Name)"
        Add-Content -Path $outputFile -Value ''
    }
}

Append-SqlFiles -DirectoryPath $tablesDir -SectionTitle 'TABLES'
Append-SqlFiles -DirectoryPath $seedsDir -SectionTitle 'SEEDS'
Append-SqlFiles -DirectoryPath $viewsDir -SectionTitle 'VIEWS'

Write-Host "migration.sql generated successfully at: $outputFile"
