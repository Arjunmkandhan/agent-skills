[CmdletBinding()]
param(
    [string]$SkillsRoot = (Split-Path -Parent $PSScriptRoot),
    [switch]$Strict,
    [switch]$SkipIndex
)

$ErrorActionPreference = 'Stop'
$problems = [System.Collections.Generic.List[string]]::new()
$catalog = [System.Collections.Generic.List[PSCustomObject]]::new()
$skillDirectories = @(Get-ChildItem -LiteralPath $SkillsRoot -Directory | Where-Object {
    -not $_.Name.StartsWith('_') -and (Test-Path -LiteralPath (Join-Path $_.FullName 'SKILL.md') -PathType Leaf)
} | Sort-Object Name)

if ($skillDirectories.Count -eq 0) {
    $problems.Add("No skill folders containing SKILL.md were found under $SkillsRoot")
}

foreach ($skill in $skillDirectories) {
    $content = [System.IO.File]::ReadAllText((Join-Path $skill.FullName 'SKILL.md'))
    $frontmatter = [regex]::Match($content, '\A\uFEFF?---\r?\n(?<yaml>.*?)\r?\n---\r?\n', [System.Text.RegularExpressions.RegexOptions]::Singleline)
    if (-not $frontmatter.Success) {
        $problems.Add("$($skill.Name): SKILL.md needs YAML frontmatter delimited by ---")
        continue
    }

    $yaml = $frontmatter.Groups['yaml'].Value
    $nameMatch = [regex]::Match($yaml, '(?m)^name:\s*(?<value>[^\s#]+)\s*$')
    $descriptionMatch = [regex]::Match($yaml, '(?m)^description:\s*(?<value>.+?)\s*$')
    if (-not $nameMatch.Success) {
        $problems.Add("$($skill.Name): frontmatter is missing name")
    } elseif ($nameMatch.Groups['value'].Value -ne $skill.Name) {
        $problems.Add("$($skill.Name): frontmatter name must match folder name")
    }
    if (-not $descriptionMatch.Success -or $descriptionMatch.Groups['value'].Value.Trim().Length -lt 20) {
        $problems.Add("$($skill.Name): description is missing or too short")
    }
    if ($content -match '(?m)^1\.\s*$|(?m)^-\s*$') {
        $problems.Add("$($skill.Name): contains an unfinished list placeholder")
    }

    $lineCount = ($content -split '\\r?\\n').Count
    if ($lineCount -gt 70) { $problems.Add("$($skill.Name): SKILL.md has $lineCount lines; maximum is 70") }
    if ($content -notmatch '(?m)^- \\*\\*Activate when:\\*\\* .+$') { $problems.Add("$($skill.Name): SKILL.md must include an Activate when trigger") }
    if ($content -notmatch '(?m)^- \\*\\*Boundary / Pair with:\\*\\* .+$') { $problems.Add("$($skill.Name): SKILL.md must include a Boundary / Pair with handoff") }
    if ($content -notmatch '(?m)^## Output contract\\s*$') { $problems.Add("$($skill.Name): SKILL.md must include an Output contract section") }

    foreach ($match in [regex]::Matches($content, '\[[^\]]+\]\((?<target>[^)]+)\)')) {
        $target = $match.Groups['target'].Value
        if ($target -match '^(https?:|mailto:|#)') { continue }
        $relative = ($target -split '#', 2)[0]
        if ([string]::IsNullOrWhiteSpace($relative)) { continue }
        $resolved = Join-Path $skill.FullName ($relative -replace '/', [System.IO.Path]::DirectorySeparatorChar)
        if (-not (Test-Path -LiteralPath $resolved)) {
            $problems.Add("$($skill.Name): missing linked resource $target")
        }
    }

    if ($nameMatch.Success -and $descriptionMatch.Success) {
        $catalog.Add([PSCustomObject]@{
            Domain = ($skill.Name -split '-', 2)[0]
            Name = $nameMatch.Groups['value'].Value.Trim()
            Description = $descriptionMatch.Groups['value'].Value.Trim()
            Path = "$($skill.Name)/SKILL.md"
        })
    }
}

if ($Strict) {
    $rootFullPath = (Resolve-Path -LiteralPath $SkillsRoot).Path.TrimEnd([System.IO.Path]::DirectorySeparatorChar, [System.IO.Path]::AltDirectorySeparatorChar)
    $allActiveSkillFiles = @(Get-ChildItem -LiteralPath $SkillsRoot -Recurse -Filter 'SKILL.md' -File | Where-Object {
        $relative = $_.FullName.Substring($rootFullPath.Length).TrimStart([System.IO.Path]::DirectorySeparatorChar, [System.IO.Path]::AltDirectorySeparatorChar)
        $firstComponent = ($relative -split '[\\/]')[0]
        -not $firstComponent.StartsWith('_')
    })
    if ($allActiveSkillFiles.Count -ne $skillDirectories.Count) {
        $problems.Add('A SKILL.md exists outside a top-level active skill folder')
    }
}

if ($problems.Count -gt 0) {
    $problems | ForEach-Object { Write-Error $_ }
    exit 1
}

if (-not $SkipIndex) {
    $sb = [System.Text.StringBuilder]::new()
    [void]$sb.AppendLine('# Shared Skills Router (Auto-Generated)')
    [void]$sb.AppendLine('')
    [void]$sb.AppendLine('> Shared playbooks are read-only during project work. Load only the 1–3 relevant skills; store mutable state in the target project .agent/ directory.')
    [void]$sb.AppendLine('')
    [void]$sb.AppendLine('## Always-on execution loop')
    [void]$sb.AppendLine('- Start: Read workflow-context-budget/SKILL.md, then target project .agent/memory/ before broad search.')
    [void]$sb.AppendLine('- Finish: Run workflow-session-retrospective/SKILL.md before ending meaningful multi-step work.')
    [void]$sb.AppendLine('- Repeat: Use workflow-skill-crystallizer/SKILL.md when a workflow repeats or has a stable 3+ file sequence.')
    [void]$sb.AppendLine('- Prune: Use workflow-memory-gardener/SKILL.md after refactors or when memory caps are exceeded.')
    [void]$sb.AppendLine('')
    [void]$sb.AppendLine('## Skills by domain')
    [void]$sb.AppendLine('')
    [void]$sb.AppendLine('| Domain | Skill | When to load | Entrypoint |')
    [void]$sb.AppendLine('| --- | --- | --- | --- |')
    foreach ($item in ($catalog | Sort-Object Domain, Name)) {
        $description = $item.Description.Replace('|', '\|')
        $line = '| ' + $item.Domain + ' | ' + $item.Name + ' | ' + $description + ' | ' + $item.Path + ' |'
        [void]$sb.AppendLine($line)
    }
    $indexPath = Join-Path $SkillsRoot 'SKILLS_INDEX.md'
    [System.IO.File]::WriteAllText($indexPath, $sb.ToString(), [System.Text.UTF8Encoding]::new($false))
    Write-Host "Generated SKILLS_INDEX.md with $($catalog.Count) skills." -ForegroundColor Cyan
}

Write-Host "Validated $($skillDirectories.Count) skills under $SkillsRoot." -ForegroundColor Green
