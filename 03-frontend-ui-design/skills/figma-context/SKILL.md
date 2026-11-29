---
name: figma-context
description: Use when the user shares a Figma URL, fileKey, nodeId, or asks to inspect or implement UI components, layouts, typography, colors, or assets directly from a Figma design via the Framelink Figma MCP (`figma`).
---

# Figma Context MCP (`GLips/Figma-Context-MCP`)

Conecta o agente diretamente aos dados estruturados da API do Figma (layout AutoLayout, tokens de cor, tipografia, espaçamentos e download de imagens/SVGs) através do servidor MCP `figma` (`figma-developer-mcp`), evitando reproduções imprecisas feitas apenas a partir de screenshots.

## Pré-requisito de Autenticação

O servidor MCP `figma` já está configurado globalmente em:
- Antigravity / Gemini: `C:\Users\Gallo\.gemini\config\mcp_config.json`
- Claude Code (`claudinho`): `C:\Users\Gallo\.claude.json`

Para autenticar com sua conta Figma, substitua `"YOUR_FIGMA_API_KEY"` pelo seu Personal Access Token (gerado em Figma > Settings > Account > Personal access tokens) ou defina a variável de ambiente `FIGMA_API_KEY` no sistema.

## Ferramentas MCP Disponíveis (`figma`)

| Ferramenta | Uso Principal |
| :--- | :--- |
| `get_figma_data` | Extrai árvore simplificada de layout, estilos, textos, cores e tokens a partir de `fileKey` e opcionalmente `nodeId` (`node-id=123-456` -> `123:456`). |
| `download_figma_images` | Baixa SVGs e imagens renderizadas dos nós selecionados para a pasta `imageDir` do projeto. |

## Fluxo Recomendado de Implementação

1. Extraia `fileKey` e `nodeId` do link do Figma compartilhado pelo usuário (ex: `https://www.figma.com/design/<FILE_KEY>/...?node-id=12-34`).
2. Chame `get_figma_data` no nó alvo para capturar hierarquia exata, espaçamentos (`gap`, `padding`), tipografia e paleta.
3. Combine com os componentes reais do **Setor 03** (`ui-component-libraries` / `shadcn/ui`, `theme-factory`, `impeccable`) e microinterações do **Setor 04** (`emil-design-eng`, `animate`), em vez de gerar `div`s absolutas sem semântica.
4. Use `download_figma_images` apenas para vetores/imagens reais do layout, mantendo SVGs de ícones padrão preferencialmente via `pocket-design` ou Lucide/Phosphor.
