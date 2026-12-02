<div align="center">

# 🌐 multi-agent-skills-hub

**Production-grade, sector-organized skills and governance architecture for AI coding agents.**  
*Native compatibility for Claude Code, Google Antigravity, OpenCode, Cursor, and Codex.*

[![License](https://img.shields.io/badge/license-MIT%2FApache--2.0-blue.svg)](#license)
[![Skills Count](https://img.shields.io/badge/skills-67%20active-success.svg)](#the-8-sectors)
[![Sectors](https://img.shields.io/badge/sectors-8%20domains-orange.svg)](#the-8-sectors)
[![Cross-Platform](https://img.shields.io/badge/platform-Windows%20%7C%20macOS%20%7C%20Linux-lightgrey.svg)](#quick-start)

[English](#english) · [Português](#português)

</div>

---

<a name="english"></a>
## The Problem

Dumping dozens of unindexed `.md` files into an AI agent's context causes severe degradation:
1. **Context Bloat:** Thousands of irrelevant tokens loaded on every turn.
2. **Slow Tool Loops:** Serial file reads and shell searches burning 6–8s per round-trip.
3. **AI Slop & Generic Motion:** Cliché layouts, invented `<button>` styles, missing states, and mechanical animations.
4. **Tool Fragmentation:** Re-configuring Claude Code, Antigravity, and Cursor separately.

## The Architecture: 8 Engineering Sectors + Knowledge Graph

`multi-agent-skills-hub` organizes **67 specialized skills** across **8 lifecycle domains**, indexed by a local **Knowledge Graph (Graphify)**:

- **Zero Context Clutter:** Agents query the local graph (`graphify query`) to load only relevant rules.
- **Anti-Slop Stack:** Combines `impeccable` (`v4.12.0`), `anti-ui-slop` (`uizze`), `thinkui-anti-slop`, `thinkui`, `taste-skill` (`v2.5.1`), `antiwebslop`, Vercel `web-design-guidelines` (`v1.1.0`), Emil Kowalski's motion engineering suite (`emilkowalski/skills`), 10 curated UI component registries, Figma MCP (`GLips/Figma-Context-MCP`), and Playwright QA (`@playwright/cli` + `@playwright/mcp`).
- **Single Source of Truth:** Canonical symlinks / NTFS junctions link `~/.claude/skills`, `~/.gemini/skills`, and `~/.agents/skills` to the exact same folder without duplicating files.

---

## Quick Start

### 1. Clone the repository

```bash
git clone https://github.com/Gallo41/multi-agent-skills-hub.git
cd multi-agent-skills-hub
```

### 2. Run the 1-Click Installer

**Windows (PowerShell):**
```powershell
.\install.ps1 -Force
```

**macOS / Linux (Bash):**
```bash
chmod +x install.sh && ./install.sh
```

The installer links every skill into:
- `~/.claude/skills` *(Claude Code)*
- `~/.gemini/skills` & `~/.gemini/config/skills` *(Google Antigravity / Gemini CLI)*
- `~/.agents/skills` *(OpenCode, Cursor, Codex)*

---

## The 8 Sectors (67 Skills)

| Sector | Focus | Key Skills & Tools |
| :--- | :--- | :--- |
| **01. Governança & Descoberta** | Niche discovery, Sprints 10%, Git Auto-Sync | `niche-discovery` (`CONTEXT.md`) + multi-agent rules |
| **02. Engenharia & Superpowers** | Core workflows, TDD & parallel subagents | `using-superpowers`, `brainstorming`, `writing-plans`, `executing-plans`, `subagent-driven-development`, `systematic-debugging`, `test-driven-development`, `verification-before-completion`, `using-git-worktrees` (13 skills) |
| **03. Frontend, UI Design & Anti-Slop** | Anti-slop gates, visual direction, components & Figma | `impeccable` (`v4.12.0`), `anti-ui-slop`, `thinkui-anti-slop`, `thinkui`, `design-taste-frontend` (`v2.5.1`), `frontend-design`, `gemini-frontend-design`, `antiwebslop`, `ui-component-libraries`, `pick-ui-library`, `figma-context` (MCP), `pocket-design` (MCP), `theme-factory`, `web-design-guidelines` (`v1.1.0`), `prototype`, `learn-taste`, `canvas-design`, `algorithmic-art` (20 skills) |
| **04. Motion & Acabamento** | Springs, choreography, gestures & 60fps polish | **Emil Kowalski Web Motion**: `emil-design-eng`, `apple-design`, `animate`, `choreograph`, `gestures`, `animation-performance`, `animation-vocabulary`, `review-animations`, `improve-animations`, `remove-animations`, `ask-emil`, `ask-sonner` (13 skills) |
| **05. React, Next.js & Mobile** | Rendering performance, Expo & Swift | 4 Vercel skills (`vercel-react-best-practices`, `vercel-composition-patterns`, `vercel-react-view-transitions`, `vercel-react-native-skills`) + `animate-expo`, `mobile-native`, `write-swift` (7 skills) |
| **06. Segurança, Cloud & Deploy** | Audits & Vercel cloud optimization | `security-audit`, `vercel-optimize`, `deploy-to-vercel`, `vercel-cli-with-tokens` (4 skills) |
| **07. QA, Browser & Testes E2E** | Real-browser verification & edge cases | `playwright-cli` (`@playwright/cli` + `@playwright/mcp`), `agent-browser`, `break-ui` (3 skills) |
| **08. Automação, Grafo & Meta-Skills** | Context graph, MCP latency & skill authoring | `graphify`, `agy-fast` (MCP), `google-maps-scraper`, `skill-creator`, `writing-skills`, `diagnosing-superpowers` (6 skills) |

---

## Knowledge Graph Navigation

Query rules or workflows in milliseconds without reading huge files:

```powershell
graphify query "anti ui slop and visual polish"
```

Interactive map: open [`graphify-out/graph.html`](graphify-out/graph.html) in any browser.

---

<a name="português"></a>
## Português

O **multi-agent-skills-hub** organiza **67 skills especializadas** em **8 setores de engenharia de ponta a ponta**: da descoberta do nicho e arquitetura até UI Design Anti-Slop, Figma MCP, Motion (Emil Kowalski), React/Mobile, Segurança, QA com Playwright e Grafo de Conhecimento.

### Como Instalar (1 Comando):
- **Windows:** `.\install.ps1 -Force`
- **macOS / Linux:** `chmod +x install.sh && ./install.sh`

Todos os links simbólicos são criados automaticamente para **Claude Code**, **Antigravity**, **Cursor**, **OpenCode** e **Codex**.

---

## License

Code and skills follow their respective upstream open-source licenses (`MIT` / `Apache-2.0`).
