<#
.SYNOPSIS
  multi-agent-skills-hub One-Click Installer for Windows
.DESCRIPTION
  Links all 67 skills across 8 sectors into Claude Code, Antigravity, OpenCode, and Cursor
  using canonical NTFS Junctions (no admin rights required).
#>

param(
    [switch]$Force
)

$ErrorActionPreference = "Stop"
$repoRoot = (Resolve-Path $PSScriptRoot).Path
$userHome = $env:USERPROFILE

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host " [multi-agent-skills-hub] Initializing Multi-Agent Skills" -ForegroundColor Cyan
Write-Host " Source: $repoRoot" -ForegroundColor Cyan
Write-Host " Target User: $userHome" -ForegroundColor Cyan
Write-Host "==========================================================" -ForegroundColor Cyan

$mirrors = @(
    (Join-Path $userHome ".claude\skills"),
    (Join-Path $userHome ".gemini\skills"),
    (Join-Path $userHome ".gemini\config\skills"),
    (Join-Path $userHome ".agents\skills")
)

foreach ($mirror in $mirrors) {
    if (-not (Test-Path $mirror)) {
        New-Item -ItemType Directory -Path $mirror -Force | Out-Null
        Write-Host "[+] Created directory: $mirror" -ForegroundColor Green
    }
}

$sectorDirs = Get-ChildItem -Path $repoRoot -Directory | Where-Object { $_.Name -match "^\d{2}-" } | Sort-Object Name
$totalSkills = 0

foreach ($sector in $sectorDirs) {
    $skillsSubdir = Join-Path $sector.FullName "skills"
    if (Test-Path $skillsSubdir) {
        $skills = Get-ChildItem -Path $skillsSubdir -Directory
        foreach ($skill in $skills) {
            $totalSkills++
            $skillName = $skill.Name
            $targetPath = $skill.FullName

            foreach ($mirror in $mirrors) {
                $linkPath = Join-Path $mirror $skillName
                if (Test-Path $linkPath) {
                    if ($Force) {
                        cmd /c "rmdir `"$linkPath`"" 2>$null
                        cmd /c "mklink /J `"$linkPath`" `"$targetPath`"" | Out-Null
                    }
                } else {
                    cmd /c "mklink /J `"$linkPath`" `"$targetPath`"" | Out-Null
                }
            }
            Write-Host "  -> [Linked] $skillName ($($sector.Name))" -ForegroundColor Gray
        }
    }
}

$claudeRouter = Join-Path $userHome ".claude\CLAUDE.md"
$geminiRouter = Join-Path $userHome ".gemini\GEMINI.md"

$routerTemplate = @"
# Global Multi-Agent Router & Knowledge Graph

> **Config Knowledge Graph**: Rules and $totalSkills skills are organized into 8 sectors in `$repoRoot` with local graph in `$repoRoot\graphify-out\`.
> Query any rule or skill without reading raw files:
> ```powershell
> Push-Location "$repoRoot"; graphify query "<topic>"; Pop-Location
> ```
> Or browse the master catalog at `$repoRoot\CATALOGO_SETORES.md`.

## Active 8 Sectors
- **01. Governança & Descoberta**: `niche-discovery` (`CONTEXT.md`), Sprints 10%, Git Auto-Sync, Multi-IA Protocol.
- **02. Engenharia & Superpowers**: 13 workflow skills (TDD, debugging, plans, parallel subagents, code review, worktrees).
- **03. Frontend, UI Design & Figma**: 20 skills (`impeccable`, `design-taste-frontend` v2.5.1, `frontend-design`, `gemini-frontend-design`, `antiwebslop`, `ui-component-libraries`, `pick-ui-library`, `figma-context` MCP, `pocket-design` MCP, `theme-factory`, `prototype`, `learn-taste`).
- **04. Motion & Acabamento**: 13 Emil Kowalski skills (`emil-design-eng`, `apple-design`, `animate`, `choreograph`, `gestures`, `animation-performance`, `review-animations`, `ask-emil`, `ask-sonner`).
- **05. React, Next.js & Mobile**: 7 skills (4 Vercel skills + `animate-expo`, `mobile-native`, `write-swift`).
- **06. Segurança, Cloud & Deploy**: 4 skills (`security-audit`, `vercel-optimize`, `deploy-to-vercel`, `vercel-cli-with-tokens`).
- **07. QA, Browser & Testes E2E**: 3 skills (`playwright-cli` + `@playwright/mcp`, `agent-browser`, `break-ui`).
- **08. Automação, IA & Conhecimento**: 6 skills (`graphify`, `agy-fast` MCP, `google-maps-scraper`, `skill-creator`, `writing-skills`, `diagnosing-superpowers`).
"@

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
if (-not (Test-Path $claudeRouter) -or $Force) {
    [System.IO.File]::WriteAllText($claudeRouter, $routerTemplate, $utf8NoBom)
    Write-Host "[+] Configured Claude Code global router: $claudeRouter" -ForegroundColor Green
}
if (-not (Test-Path $geminiRouter) -or $Force) {
    [System.IO.File]::WriteAllText($geminiRouter, $routerTemplate, $utf8NoBom)
    Write-Host "[+] Configured Gemini / Antigravity global router: $geminiRouter" -ForegroundColor Green
}

Write-Host "==========================================================" -ForegroundColor Cyan
Write-Host " [SUCCESS] $totalSkills skills linked across 8 sectors!" -ForegroundColor Green
Write-Host " Compatible with: Claude Code, Antigravity, Cursor, OpenCode" -ForegroundColor Yellow
Write-Host "==========================================================" -ForegroundColor Cyan
