# Matriz de Decisão Visual (Skills de UI & Design)

Ao trabalhar em interfaces, design systems ou peças visuais, cite explicitamente o nome da skill escolhida quando houver opções próximas:

| Cenário / Necessidade | Combinação Recomendada | Observação Chave |
| :--- | :--- | :--- |
| **Partindo de um link/layout do Figma** | `figma-context` + `ui-component-libraries` | Extrai layout e tokens via `get_figma_data` (MCP `figma`) e mapeia para shadcn/Base UI/Coss UI em vez de `div`s absolutas. |
| **Landing page / site institucional de alto nível** | `design-taste-frontend` (`v2.5.1`) + `impeccable` (modo `Persuade`) | `design-taste-frontend` traz sistema completo com fotos curadas e finish gate; `impeccable` refina tipografia (`typeset`), hierarquia e slop. |
| **Dashboard / Admin / App UI densa** | `impeccable` (modo `Operate`) + `ui-component-libraries` + `design-taste-frontend/references/app-screens.md` | Priorizar escaneabilidade, bordas sutis, tabelas/filtros Kibo/Coss e checagem de estados vazios/erro. |
| **Site criativo ou direção sob medida sem templates** | `frontend-design` + `gemini-frontend-design` + `antiwebslop` | Disciplina estrita de 3 tamanhos tipográficos, abandono do split 50/50 e paletas fora do clichê bege/neon. |
| **Refinar, polir ou auditar tela existente** | `impeccable` (`critique`, `audit`, `polish`, `bolder`, `quieter`, `distill`) + `learn-taste` | Ao corrigir preferências estéticas na sessão, persistir a regra em `DESIGN.md` via `learn-taste`. |
| **Escolher componentes / ícones / paletas / protótipos** | `ui-component-libraries` + `pick-ui-library` + `pocket-design` (MCP) + `prototype` | Nunca inventar botão ou modal do zero; para explorar opções visuais rápidas, usar `prototype`. |
| **Aplicar paleta pronta / temas** | `theme-factory` + `pocket-design` (`make_palette`, `check_contrast`) | 10 temas prontos em `themes/*.md` + validação WCAG AA/APCA. |
| **App React + shadcn/ui multi-tela em arquivo único** | `web-artifacts-builder` | **Não usar** para HTML simples (ver `compatibilidade-windows-ui.md` para Git Bash + `pnpm`). |
| **Arte generativa (p5.js) / peças `.png`/`.pdf`** | `algorithmic-art` / `canvas-design` | Utiliza fontes locais em `canvas-fonts/`. |

## Relação com Outros Setores
- **Motion & Acabamento (Setor 04):** Para animações, springs, gestos, Sonner e UI polish — [`../../04-motion-animacoes-acabamento/SETOR.md`](../../04-motion-animacoes-acabamento/SETOR.md).
- **React, Next.js & Mobile (Setor 05):** Para performance de renderização, composição e mobile nativo/Expo — [`../../05-react-nextjs-mobile/SETOR.md`](../../05-react-nextjs-mobile/SETOR.md).
- **QA & Testes Visuais no Navegador (Setor 07):** Para validar telas no Chromium real (`playwright-cli` / `@playwright/mcp`) e estressar layouts (`break-ui`) — [`../../07-qa-browser-testes/SETOR.md`](../../07-qa-browser-testes/SETOR.md).
