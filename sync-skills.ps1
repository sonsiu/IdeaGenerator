<#
.SYNOPSIS
Syncs marker-delimited shared resource sections into skills and optionally publishes skills to Claude Code and Antigravity.

.PARAMETER RepoOnly
Only syncs shared resource sections inside this repository without copying skills to installed app directories.

.EXAMPLE
.\sync-skills.ps1 -RepoOnly

.EXAMPLE
.\sync-skills.ps1
#>
[CmdletBinding()]
param(
    [switch]$RepoOnly
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$RepoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path

# 1. Shared resource -> skill reference sync map
# Add new skills or shared files here. Only the block between SYNC:START and SYNC:END is updated;
# any skill-specific content after SYNC:END (Section B) is preserved untouched.
$SharedSyncMap = @(
    @{
        SourceRel  = 'shared-resources/genre-recipes.md'
        TargetRel  = 'suggest-general-ideas-and-schedule/references/genre-recipes.md'
        OriginNote = '> This is a copy of ../../shared-resources/genre-recipes.md'
    }
    @{
        SourceRel  = 'shared-resources/genre-recipes.md'
        TargetRel  = 'longform-humanlike-animal-behaviour-idea&script-generator/references/genre-recipes.md'
        OriginNote = '> This is a copy of ../../shared-resources/genre-recipes.md'
    }
)

# 2. Skills to publish when -RepoOnly is NOT specified
$SkillsToPublish = @(
    'suggest-general-ideas-and-schedule'
)

$InstallTargets = @(
    (Join-Path $HOME '.claude\skills'),
    (Join-Path $HOME '.agents\skills')
)

$Utf8NoBom = New-Object System.Text.UTF8Encoding($false)

function Read-Utf8Text {
    param([string]$Path)
    return [System.IO.File]::ReadAllText($Path, [System.Text.Encoding]::UTF8)
}

function Write-Utf8Text {
    param([string]$Path, [string]$Text)
    $parent = Split-Path -Parent $Path
    if (-not (Test-Path -LiteralPath $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }
    [System.IO.File]::WriteAllText($Path, $Text, $Utf8NoBom)
}

function Strip-SourceBanner {
    param([string]$Text)
    # Remove optional leading <!-- Source of truth: ... --> comment from canonical file
    return [regex]::Replace($Text, '^\s*<!--\s*Source of truth:.*?-->\s*(\r?\n)+', '', [System.Text.RegularExpressions.RegexOptions]::Singleline)
}

Write-Host '=== Syncing shared resource sections ===' -ForegroundColor Cyan

foreach ($entry in $SharedSyncMap) {
    $sourcePath = Join-Path $RepoRoot ($entry.SourceRel -replace '/', '\')
    $targetPath = Join-Path $RepoRoot ($entry.TargetRel -replace '/', '\')

    if (-not (Test-Path -LiteralPath $sourcePath)) {
        throw "Shared source not found: $sourcePath"
    }

    $sourceRaw = Read-Utf8Text -Path $sourcePath
    $sourceClean = (Strip-SourceBanner -Text $sourceRaw).TrimEnd("`r", "`n")

    $startMarker = "<!-- SYNC:START $($entry.SourceRel) -->"
    $endMarker   = '<!-- SYNC:END -->'

    $syncedBlock = @(
        $startMarker
        $entry.OriginNote
        ''
        $sourceClean
        $endMarker
    ) -join "`r`n"

    if (Test-Path -LiteralPath $targetPath) {
        $existing = Read-Utf8Text -Path $targetPath
        $startIdx = $existing.IndexOf($startMarker)
        $endIdx   = $existing.IndexOf($endMarker)

        if ($startIdx -lt 0 -or $endIdx -lt 0 -or $endIdx -lt $startIdx) {
            throw "Safety stop: '$targetPath' exists without valid '$startMarker' and '$endMarker' markers. Add markers manually so custom Section B content is not lost."
        }

        $before = $existing.Substring(0, $startIdx)
        $after  = $existing.Substring($endIdx + $endMarker.Length)
        $updated = $before + $syncedBlock + $after
        Write-Utf8Text -Path $targetPath -Text $updated
        Write-Host "Updated Section A in $($entry.TargetRel) (Section B preserved)"
    }
    else {
        $initial = $syncedBlock + "`r`n`r`n<!-- Section B: Skill-specific genre rules or additions below this line are preserved across syncs -->`r`n"
        Write-Utf8Text -Path $targetPath -Text $initial
        Write-Host "Created $($entry.TargetRel) with Section A + Section B placeholder"
    }
}

if ($RepoOnly) {
    Write-Host 'Done (-RepoOnly specified; skipped publishing to installed skill folders).' -ForegroundColor Green
    exit 0
}

Write-Host '=== Publishing skills to installed folders ===' -ForegroundColor Cyan

foreach ($skillName in $SkillsToPublish) {
    $srcDir = Join-Path $RepoRoot $skillName
    if (-not (Test-Path -LiteralPath $srcDir)) {
        throw "Skill source directory not found: $srcDir"
    }

    foreach ($root in $InstallTargets) {
        if (-not (Test-Path -LiteralPath $root)) {
            New-Item -ItemType Directory -Path $root -Force | Out-Null
        }
        $dstDir = Join-Path $root $skillName
        if (Test-Path -LiteralPath $dstDir) {
            Remove-Item -LiteralPath $dstDir -Recurse -Force
        }
        Copy-Item -LiteralPath $srcDir -Destination $dstDir -Recurse -Force
        Write-Host "Published $skillName -> $dstDir"
    }
}

Write-Host 'All sync and publish steps completed.' -ForegroundColor Green
