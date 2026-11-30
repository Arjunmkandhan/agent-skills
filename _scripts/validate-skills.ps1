[CmdletBinding()]
param(
    [string]$SkillsRoot = (Split-Path -Parent $PSScriptRoot),
    [switch]$Strict
)

$ErrorActionPreference = 'Stop'
$problems = [System.Collections.Generic.List[string]]::new()
$skillDirectories = Get-ChildItem -LiteralPath $SkillsRoot -Directory | Where-Object {
    -not $_.Name.StartsWith('_') -and (Test-Path -LiteralPath (Join-Path $_.FullName 'SKILL.md') -PathType Leaf)
}

if ($skillDirectories.Count -eq 0) {
    $problems.Add("No skill folders containing SKILL.md were found under $SkillsRoot")
}

foreach ($skill in $skillDirectories) {
    $skillFile = Join-Path $skill.FullName 'SKILL.md'
    $text = [System.IO.File]::ReadAllText($skillFile)
    $frontmatter = [regex]::Match($text, '\A\uFEFF?---\r?\n(?<yaml>.*?)\r?\n---\r?\n', [System.Text.RegularExpressions.RegexOptions]::Singleline)

    if (-not $frontmatter.Success) {
        $problems.Add("$($skill.Name): SKILL.md needs YAML frontmatter delimited by ---")
        continue
    }

    $nameMatch = [regex]::Match($frontmatter.Groups['yaml'].Value, '(?m)^name:\s*(?<value>[^\s#]+)\s*$')
    $descriptionMatch = [regex]::Match($frontmatter.Groups['yaml'].Value, '(?m)^description:\s*(?<value>.+?)\s*$')
    if (-not $nameMatch.Success) {
        $problems.Add("$($skill.Name): frontmatter is missing name")
    } elseif ($nameMatch.Groups['value'].Value -ne $skill.Name) {
        $problems.Add("$($skill.Name): frontmatter name must match folder name")
    }
    if (-not $descriptionMatch.Success -or $descriptionMatch.Groups['value'].Value.Trim().Length -lt 20) {
        $problems.Add("$($skill.Name): description is missing or too short")
    }
    if ($text -match '(?m)^1\.\s*$|(?m)^-\s*$') {
        $problems.Add("$($skill.Name): contains an unfinished list placeholder")
    }

    foreach ($match in [regex]::Matches($text, '\[[^\]]+\]\((?<target>[^)]+)\)')) {
        $target = $match.Groups['target'].Value
        if ($target -match '^(https?:|mailto:|#)') { continue }
        $relativeTarget = ($target -split '#', 2)[0]
        if ([string]::IsNullOrWhiteSpace($relativeTarget)) { continue }
        $resolvedTarget = Join-Path $skill.FullName ($relativeTarget -replace '/', [System.IO.Path]::DirectorySeparatorChar)
        if (-not (Test-Path -LiteralPath $resolvedTarget)) {
            $problems.Add("$($skill.Name): missing linked resource $target")
        }
    }
}

if ($Strict) {
    $allSkillFiles = Get-ChildItem -LiteralPath $SkillsRoot -Recurse -Filter 'SKILL.md' -File
    if ($allSkillFiles.Count -ne $skillDirectories.Count) {
        $problems.Add('A SKILL.md exists outside a top-level skill folder')
    }
}

if ($problems.Count -gt 0) {
    $problems | ForEach-Object { Write-Error $_ }
    exit 1
}

Write-Host "Validated $($skillDirectories.Count) skills under $SkillsRoot." -ForegroundColor Green
