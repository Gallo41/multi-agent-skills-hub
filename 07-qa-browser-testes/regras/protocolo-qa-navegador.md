# Protocolo de QA, Navegador em Tempo Real & Testes Visuais

## 1. Playwright CLI vs Playwright MCP vs Agent Browser

| Ferramenta | Melhor Cenário de Uso | Como Acionar |
| :--- | :--- | :--- |
| **`playwright-cli`** (`@playwright/cli`) | Fluxos de codificação com alta eficiência de tokens, gravação de testes E2E, traces, vídeos, storage-state e mocking via shell. | `playwright-cli open <url>` / `playwright-cli snapshot` / `playwright-cli --help` |
| **MCP `playwright`** (`@playwright/mcp`) | Loops agênticos contínuos e exploração interativa no Claude Code ou Antigravity usando accessibility snapshots sem poluir o contexto com imagens pesadas. | Servidor MCP `playwright` configurado em `mcp_config.json` e `.claude.json` |
| **`agent-browser`** | Automação rápida CLI/MCP complementar e fluxos já integrados no Antigravity. | Skill `agent-browser` / MCP `agent-browser` |

## 2. Stress Testing de Casos Extremos (`break-ui`)
Antes de fechar uma nova tela ou componente de dados, rode `break-ui` para validar truncamento, overflow, layout responsivo (mobile `390px` e desktop `1440px`), estados vazios e contagens extremas sem quebrar a hierarquia visual.

## 3. Higiene de Imagens (Regra de Latência)
Em sessões longas de código (>150k tokens), delegue a inspeção visual de screenshots para subagentes que retornem apenas um resumo textual (seletores, problemas e correções), evitando invalidar o cache multimodal na conversa principal.
