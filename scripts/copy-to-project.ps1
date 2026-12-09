<#
.SYNOPSIS
    Copies tier-matched AI-Native Design Engineer starter files into a target project repository.

.DESCRIPTION
    Copies AGENTS.md, docs templates, and starter design token files from deseng-starter
    into a target project directory based on Complexity Tier (1-4). Existing files are
    preserved unless -Force is specified.

.PARAMETER Target
    Path to the target project repository.

.PARAMETER Tier
    Project complexity tier (1 = Landing/Portfolio, 2 = Tool/Design System, 3 = Full-Stack SaaS, 4 = Payments/AI/Multi-tenant SaaS).

.PARAMETER IncludeClaude
    Also copy CLAUDE.md pointer file to the target project root.

.PARAMETER IncludeTokenScript
    Also copy the optional DTCG JSON example and Node token build script.

.PARAMETER Force
    Overwrite existing files in the target directory.

.EXAMPLE
    .\scripts\copy-to-project.ps1 -Target "C:\Dev\my-app" -Tier 3

.EXAMPLE
    .\scripts\copy-to-project.ps1 -Target "C:\Dev\my-saas" -Tier 4 -IncludeClaude -IncludeTokenScript
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$Target,

    [Parameter(Mandatory = $false)]
    [ValidateSet(1, 2, 3, 4)]
    [int]$Tier = 2,

    [switch]$IncludeClaude,
    [switch]$IncludeTokenScript,
    [switch]$Force
)

$ErrorActionPreference = "Stop"

$StarterRoot = Split-Path -Parent $PSScriptRoot
$TargetRoot = [System.IO.Path]::GetFullPath($Target)

if (-not (Test-Path -LiteralPath $TargetRoot)) {
    New-Item -ItemType Directory -Path $TargetRoot -Force | Out-Null
    Write-Host "Created target directory: $TargetRoot" -ForegroundColor Cyan
}

# Build file copy manifest by complexity tier (Source relative to StarterRoot -> Destination relative to TargetRoot)
$FilesToCopy = [System.Collections.Generic.List[hashtable]]::new()

# Tier 1: Landing page / portfolio
$FilesToCopy.Add(@{ Src = "templates\AGENTS.md"; Dst = "AGENTS.md" })
$FilesToCopy.Add(@{ Src = "templates\docs\DESIGN.md"; Dst = "docs\DESIGN.md" })
$FilesToCopy.Add(@{ Src = "templates\docs\PLAN.md"; Dst = "docs\PLAN.md" })
$FilesToCopy.Add(@{ Src = "design-system\tokens.starter.css"; Dst = "src\styles\tokens.css" })

if ($IncludeClaude) {
    $FilesToCopy.Add(@{ Src = "templates\CLAUDE.md"; Dst = "CLAUDE.md" })
}

# Tier 2: Interactive tool / design system
if ($Tier -ge 2) {
    $FilesToCopy.Add(@{ Src = "templates\docs\PRODUCT.md"; Dst = "docs\PRODUCT.md" })
    $FilesToCopy.Add(@{ Src = "templates\docs\TOKENS.md"; Dst = "docs\TOKENS.md" })
    $FilesToCopy.Add(@{ Src = "templates\docs\COMPONENTS.md"; Dst = "docs\COMPONENTS.md" })
}

# Tier 3: Full-stack SaaS (accounts & persistent DB)
if ($Tier -ge 3) {
    $FilesToCopy.Add(@{ Src = "templates\docs\ARCHITECTURE.md"; Dst = "docs\ARCHITECTURE.md" })
    $FilesToCopy.Add(@{ Src = "templates\docs\DATABASE.md"; Dst = "docs\DATABASE.md" })
    $FilesToCopy.Add(@{ Src = "templates\docs\TESTING.md"; Dst = "docs\TESTING.md" })
    $FilesToCopy.Add(@{ Src = "templates\.env.example"; Dst = ".env.example" })
}

# Tier 4: Payments, AI integrations, or multi-tenant SaaS
if ($Tier -ge 4) {
    $FilesToCopy.Add(@{ Src = "templates\docs\DECISIONS.md"; Dst = "docs\DECISIONS.md" })
}

if ($IncludeTokenScript) {
    $FilesToCopy.Add(@{ Src = "design-system\tokens.dtcg.example.json"; Dst = "tokens\figma-tokens.json" })
    $FilesToCopy.Add(@{ Src = "design-system\build-tokens.example.mjs"; Dst = "scripts\build-tokens.mjs" })
}

$CopiedCount = 0
$SkippedCount = 0

foreach ($item in $FilesToCopy) {
    $srcPath = Join-Path $StarterRoot $item.Src
    $dstPath = Join-Path $TargetRoot $item.Dst
    $dstDir = Split-Path -Parent $dstPath

    if (-not (Test-Path -LiteralPath $srcPath)) {
        throw "Missing starter template file: $srcPath"
    }

    if ((Test-Path -LiteralPath $dstPath) -and (-not $Force)) {
        Write-Host "  [skip] $($item.Dst) (already exists; pass -Force to overwrite)" -ForegroundColor Yellow
        $SkippedCount++
        continue
    }

    if (-not (Test-Path -LiteralPath $dstDir)) {
        New-Item -ItemType Directory -Path $dstDir -Force | Out-Null
    }

    Copy-Item -LiteralPath $srcPath -Destination $dstPath -Force
    Write-Host "  [copy] $($item.Dst)" -ForegroundColor Green
    $CopiedCount++
}

Write-Host ""
Write-Host "Done! Tier $Tier starter files ready in $TargetRoot ($CopiedCount copied, $SkippedCount skipped)." -ForegroundColor Cyan
Write-Host "Next step: Open $TargetRoot with your AI coding agent and run prompts\01-project-discovery.md." -ForegroundColor White
