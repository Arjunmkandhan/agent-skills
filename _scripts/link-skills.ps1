# run it whenever you add a new skill folder. It uses Windows Directory Junctions so it works without Administrator privileges:
$SkillsRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$Targets = @(
    "$HOME\.claude\skills",
    "$HOME\.agents\skills",
    "$HOME\.config\opencode\skills",
    "$HOME\.gemini\antigravity\skills"
)

$SkillDirs = Get-ChildItem -Path $SkillsRoot -Directory | Where-Object {
    -not $_.Name.StartsWith("_") -and (Test-Path (Join-Path $_.FullName "SKILL.md"))
}

foreach ($target in $Targets) {
    New-Item -ItemType Directory -Path $target -Force | Out-Null

    foreach ($skill in $SkillDirs) {
        $linkPath = Join-Path $target $skill.Name

        if (Test-Path $linkPath) {
            $item = Get-Item $linkPath -Force
            if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) {
                cmd /c rmdir "$linkPath" | Out-Null
            } else {
                Write-Warning "Skipped $linkPath (non-junction directory already exists)"
                continue
            }
        }

        New-Item -ItemType Junction -Path $linkPath -Target $skill.FullName | Out-Null
    }
}

Write-Host "Linked $($SkillDirs.Count) skills across all agent directories." -ForegroundColor Green
