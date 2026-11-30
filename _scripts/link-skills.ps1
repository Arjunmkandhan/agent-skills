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
    (Join-Path $HOME '.gemini\antigravity\skills')
)
$targets = @($defaultTargets + $AdditionalTargets | Select-Object -Unique)
$skillDirectories = Get-ChildItem -LiteralPath $SkillsRoot -Directory | Where-Object {
    -not $_.Name.StartsWith('_') -and (Test-Path -LiteralPath (Join-Path $_.FullName 'SKILL.md') -PathType Leaf)
}

$created = 0
$skipped = 0
foreach ($target in $targets) {
    New-Item -ItemType Directory -Path $target -Force | Out-Null
    foreach ($skill in $skillDirectories) {
        $linkPath = Join-Path $target $skill.Name
        if (Test-Path -LiteralPath $linkPath) {
            $existing = Get-Item -LiteralPath $linkPath -Force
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

Write-Host "Linked $created skill folders; skipped $skipped existing paths." -ForegroundColor Green
Write-Host 'Use -AdditionalTargets with a platform-specific skills directory (for example, a repository .github\skills directory).' -ForegroundColor DarkGray
