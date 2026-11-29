#!/usr/bin/env bash
# multi-agent-skills-hub One-Click Installer for macOS and Linux
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
USER_HOME="$HOME"

echo "=========================================================="
echo " [multi-agent-skills-hub] Initializing Multi-Agent Skills"
echo " Source: $REPO_ROOT"
echo " Target Home: $USER_HOME"
echo "=========================================================="

MIRRORS=(
    "$USER_HOME/.claude/skills"
    "$USER_HOME/.gemini/skills"
    "$USER_HOME/.gemini/config/skills"
    "$USER_HOME/.agents/skills"
)

for mirror in "${MIRRORS[@]}"; do
    mkdir -p "$mirror"
done

total_skills=0
for sector in "$REPO_ROOT"/[0-9][0-9]-*; do
    if [ -d "$sector/skills" ]; then
        for skill in "$sector/skills"/*; do
            if [ -d "$skill" ]; then
                skill_name="$(basename "$skill")"
                total_skills=$((total_skills + 1))
                for mirror in "${MIRRORS[@]}"; do
                    ln -sfn "$skill" "$mirror/$skill_name"
                done
                echo "  -> [Linked] $skill_name ($(basename "$sector"))"
            fi
        done
    fi
done

CLAUDE_ROUTER="$USER_HOME/.claude/CLAUDE.md"
GEMINI_ROUTER="$USER_HOME/.gemini/GEMINI.md"

ROUTER_CONTENT="# Global Multi-Agent Router & Knowledge Graph

> **Config Knowledge Graph**: Rules and $total_skills skills are organized into 8 sectors in \`$REPO_ROOT\` with local graph in \`$REPO_ROOT/graphify-out/\`.
> Query any rule or skill without reading raw files:
> \`\`\`bash
> cd \"$REPO_ROOT\" && graphify query \"<topic>\" && cd -
> \`\`\`

## Active 8 Sectors
- **01. Governance & Discovery**: \`niche-discovery\`, Sprints 10%, Git Auto-Sync, Multi-IA Protocol.
- **02. Engineering & Superpowers**: 13 workflow skills (TDD, debugging, execution plans, parallel subagents, code review, worktrees).
- **03. Frontend, UI Design & Figma**: 17 skills (\`impeccable\`, \`design-taste-frontend\` v2.5.1, \`frontend-design\`, \`gemini-frontend-design\`, \`antiwebslop\`, \`ui-component-libraries\`, \`pick-ui-library\`, \`figma-context\` MCP, \`pocket-design\` MCP, \`theme-factory\`, \`prototype\`).
- **04. Motion & Polish (Emil Kowalski)**: 13 skills (\`emil-design-eng\`, \`apple-design\`, \`animate\`, \`choreograph\`, \`gestures\`, \`animation-performance\`, \`review-animations\`, \`ask-sonner\`).
- **05. React, Next.js & Mobile**: 7 skills (4 Vercel skills + \`animate-expo\`, \`mobile-native\`, \`write-swift\`).
- **06. Security, Cloud & Deploy**: 4 skills (\`security-audit\`, \`vercel-optimize\`, \`deploy-to-vercel\`, \`vercel-cli-with-tokens\`).
- **07. QA, Browser & E2E Testing**: 3 skills (\`playwright-cli\` + \`@playwright/mcp\`, \`agent-browser\`, \`break-ui\`).
- **08. Automation, Knowledge Graph & Meta**: 6 skills (\`graphify\`, \`agy-fast\` MCP, \`google-maps-scraper\`, \`skill-creator\`, \`writing-skills\`, \`diagnosing-superpowers\`).
"

if [ ! -f "$CLAUDE_ROUTER" ]; then
    printf "%s" "$ROUTER_CONTENT" > "$CLAUDE_ROUTER"
    echo "[+] Configured Claude Code global router: $CLAUDE_ROUTER"
fi
if [ ! -f "$GEMINI_ROUTER" ]; then
    printf "%s" "$ROUTER_CONTENT" > "$GEMINI_ROUTER"
    echo "[+] Configured Gemini / Antigravity global router: $GEMINI_ROUTER"
fi

echo "=========================================================="
echo " [SUCCESS] $total_skills skills linked across 8 sectors!"
echo " Compatible with Claude Code, Antigravity, Cursor, OpenCode"
echo "=========================================================="
