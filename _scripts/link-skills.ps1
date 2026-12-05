[CmdletBinding()]
param(
    [string]$SkillsRoot = (Split-Path -Parent $PSScriptRoot),
    [string[]]$AdditionalTargets = @()
)

$ErrorActionPreference = 'Stop'

$defaultTargets = @(
    (Join-Path $HOME '.codex\skills'),
    (Join-Path $HOME '.claude\skills'),
    (Join-Path $HOME '.agents\skills'),
    (Join-Path $HOME '.config\opencode\skills'),
    (Join-Path $HOME '.gemini\skills'),
    (Join-Path $HOME '.gemini\antigravity\skills')
)
$targets = @($defaultTargets + $AdditionalTargets | Select-Object -Unique)

$legacySkillNames = @(
    'mobile-modern-ui-andriod-app-dev',
    'mobile-android-product-ux'
)

$skillDirectories = @(Get-ChildItem -LiteralPath $SkillsRoot -Directory | Where-Object {
    -not $_.Name.StartsWith('_') -and (Test-Path -LiteralPath (Join-Path $_.FullName 'SKILL.md') -PathType Leaf)
} | Sort-Object Name)

$created = 0
$skipped = 0
$removedLegacy = 0

foreach ($target in $targets) {
    New-Item -ItemType Directory -Path $target -Force | Out-Null

    # Remove only old junctions/symlinks; never delete copied folders or user data.
    foreach ($legacyName in $legacySkillNames) {
        $legacyPath = Join-Path $target $legacyName
        $legacyItem = Get-Item -LiteralPath $legacyPath -Force -ErrorAction SilentlyContinue
        if ($null -eq $legacyItem) { continue }

        if ($legacyItem.LinkType -in @('Junction', 'SymbolicLink')) {
            Remove-Item -LiteralPath $legacyPath -Force
            Write-Host "Removed archived skill link: $legacyPath" -ForegroundColor Yellow
            $removedLegacy++
        } else {
            Write-Warning "Preserved non-link legacy path: $legacyPath"
        }
    }

    foreach ($skill in $skillDirectories) {
        $linkPath = Join-Path $target $skill.Name
        $existing = Get-Item -LiteralPath $linkPath -Force -ErrorAction SilentlyContinue
        if ($null -ne $existing) {
            $existingTarget = @($existing.Target) -join '; '
            if ($existing.LinkType -eq 'Junction' -and $existingTarget -eq $skill.FullName) {
                continue
            }
            Write-Warning "Skipped existing path: $linkPath"
            $skipped++
            continue
        }

        New-Item -ItemType Junction -Path $linkPath -Target $skill.FullName | Out-Null
        $created++
    }
}

Write-Host "Linked $created skill folders; removed $removedLegacy archived links; skipped $skipped existing paths." -ForegroundColor Green
