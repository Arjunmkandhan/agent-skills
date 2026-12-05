[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$ProjectPath,
    [switch]$Force,
    [switch]$LinkAgentEntrypoints
)

$ErrorActionPreference = 'Stop'
if (-not (Test-Path -LiteralPath $ProjectPath -PathType Container)) {
    throw "ProjectPath must be an existing directory: $ProjectPath"
}

$skillsRoot = Split-Path -Parent $PSScriptRoot
$templateRoot = Join-Path $skillsRoot '_templates/project-memory'
$targetRoot = (Resolve-Path -LiteralPath $ProjectPath).Path
$files = @(
    'AGENTS.md',
    '.agent/memory/project-map.md',
    '.agent/memory/gotchas.md',
    '.agent/memory/handoff.md'
)

# Preflight every template before writing anything, avoiding a partial bootstrap.
$missingTemplates = @($files | Where-Object {
    -not (Test-Path -LiteralPath (Join-Path $templateRoot $_) -PathType Leaf)
})
if ($missingTemplates.Count -gt 0) {
    throw "Missing project-memory template(s): $($missingTemplates -join ', ')"
}

foreach ($relative in $files) {
    $source = Join-Path $templateRoot $relative
    $destination = Join-Path $targetRoot $relative
    $parent = Split-Path -Parent $destination
    if (-not (Test-Path -LiteralPath $parent)) {
        New-Item -ItemType Directory -Path $parent -Force | Out-Null
    }
    if ((Test-Path -LiteralPath $destination -PathType Leaf) -and -not $Force) {
        Write-Host "Kept existing: $relative"
        continue
    }
    Copy-Item -LiteralPath $source -Destination $destination -Force
    Write-Host "Created: $relative"
}

New-Item -ItemType Directory -Path (Join-Path $targetRoot '.agent/skills') -Force | Out-Null

if ($LinkAgentEntrypoints) {
    $aliases = @(
        @{ Path = 'CLAUDE.md'; Content = 'Read AGENTS.md first; follow its project and memory protocols.' },
        @{ Path = '.gemini/GEMINI.md'; Content = 'Read AGENTS.md first; follow its project and memory protocols.' }
    )
    foreach ($alias in $aliases) {
        $destination = Join-Path $targetRoot $alias.Path
        $parent = Split-Path -Parent $destination
        if (-not (Test-Path -LiteralPath $parent)) {
            New-Item -ItemType Directory -Path $parent -Force | Out-Null
        }
        if ((Test-Path -LiteralPath $destination -PathType Leaf) -and -not $Force) {
            Write-Host "Kept existing: $($alias.Path)"
            continue
        }
        [System.IO.File]::WriteAllText($destination, $alias.Content + [Environment]::NewLine, [System.Text.UTF8Encoding]::new($false))
        Write-Host "Created: $($alias.Path)"
    }
}

Write-Host "Initialized project memory in $targetRoot"
Write-Host "Project memory is mutable here; shared skills remain read-only."
