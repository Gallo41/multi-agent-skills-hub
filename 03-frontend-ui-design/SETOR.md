# Setor 03 — Frontend, UI Design, Design Systems & Figma

Este setor concentra a direção visual, tipografia, layouts anti-slop, sistemas de componentes, integração com Figma, auditorias de UX/copy, prototipação rápida e mídia visual.

> Para **animações, coreografia e acabamento tátil**, consulte o **Setor 04** ([`../04-motion-animacoes-acabamento/SETOR.md`](../04-motion-animacoes-acabamento/SETOR.md)).  
> Para **performance React/Next.js/Mobile**, consulte o **Setor 05** ([`../05-react-nextjs-mobile/SETOR.md`](../05-react-nextjs-mobile/SETOR.md)).

## Regras do Setor
- [`regras/matriz-decisao-visual.md`](./regras/matriz-decisao-visual.md) — Como escolher e combinar `impeccable`, `design-taste-frontend` (v2.5.1), `frontend-design`, `gemini-frontend-design`, `ui-component-libraries`, `figma-context` e `pocket-design`.
- [`regras/compatibilidade-windows-ui.md`](./regras/compatibilidade-windows-ui.md) — Execução obrigatória via Git Bash + `pnpm` para `web-artifacts-builder` no Windows.

## Skills do Setor (`skills/`) — 17 Skills

### A. Direção Visual, Tipografia, Layouts & Anti-Slop
| Skill | Especialidade | Arquivo Principal |
| :--- | :--- | :--- |
| `impeccable` | `v4.12.0`: tipografia, layouts, modos (`Persuade`, `Operate`, `Read`, `Experience`), detector de slop e 24 comandos (`polish`, `critique`, `audit`, `typeset`, `layout`, `bolder`, `quieter`, `distill`, `harden`). | [`SKILL.md`](./skills/impeccable/SKILL.md) |
| `design-taste-frontend` | `tasteskill v2.5.1`: sites profissionais completos com `starter.html`, `system.css`, fotos curadas, ícones reais e finish gate (`gate.mjs` / `consistency.mjs`); inclui módulos `references/app-screens/` para dashboards. | [`SKILL.md`](./skills/design-taste-frontend/SKILL.md) |
| `frontend-design` | Direção estética autêntica e interfaces web de produção. | [`SKILL.md`](./skills/frontend-design/SKILL.md) |
| `gemini-frontend-design` | Guia Google Gemini: estética sob medida (anti-bege/neon), disciplina estrita de 3 tamanhos tipográficos e abandono de hero split 50/50. | [`SKILL.md`](./skills/gemini-frontend-design/SKILL.md) |
| `antiwebslop` | Rigor anti-genérico, auditoria visual (`slop-lint.mjs`) e padrões premium. | [`SKILL.md`](./skills/antiwebslop/SKILL.md) |

### B. Bibliotecas de UI, Figma, Tokens & Assets
| Skill | Especialidade | Arquivo Principal |
| :--- | :--- | :--- |
| `ui-component-libraries` | Catálogo das 10 bibliotecas e registries essenciais (shadcn/ui, Coss UI, Kibo UI, Bencho, Radix, Magic UI, Preline, React Bits, Aceternity, Tactile). | [`SKILL.md`](./skills/ui-component-libraries/SKILL.md) |
| `pick-ui-library` | Escolha curada de bibliotecas especializadas (drawers Vaul, toasts Sonner, command menus, OTP, drag & drop, charts, virtualização). | [`SKILL.md`](./skills/pick-ui-library/SKILL.md) |
| `figma-context` | Ponte com o servidor MCP `figma` (`GLips/Figma-Context-MCP`) para ler layouts, tokens e baixar assets diretamente de links do Figma. | [`SKILL.md`](./skills/figma-context/SKILL.md) |
| `pocket-design` | Servidor MCP (`pocket-design`): ícones SVG, Google Fonts/Fontshare, shadcn/React Bits, easings, paletas OKLCH e contraste WCAG/APCA. | [`SKILL.md`](./skills/pocket-design/SKILL.md) |
| `theme-factory` | Aplicação de 10 temas prontos (`themes/*.md`) ou criação de tema customizado. | [`SKILL.md`](./skills/theme-factory/SKILL.md) |

### C. Prototipação, Guidelines & Mídia Generativa
| Skill | Especialidade | Arquivo Principal |
| :--- | :--- | :--- |
| `prototype` | Gera múltiplas versões visualmente distintas do mesmo componente atrás de um seletor interativo ao vivo. | [`SKILL.md`](./skills/prototype/SKILL.md) |
| `learn-taste` | Transforma correções de design da sessão em regras permanentes (`DESIGN.md`, skill ou lint). | [`SKILL.md`](./skills/learn-taste/SKILL.md) |
| `web-design-guidelines` | Auditoria de acessibilidade, UX e diretrizes Vercel Web Interface. | [`SKILL.md`](./skills/web-design-guidelines/SKILL.md) |
| `writing-guidelines` | Tom de voz, microcopy e diretrizes de escrita em interfaces web. | [`SKILL.md`](./skills/writing-guidelines/SKILL.md) |
| `web-artifacts-builder` | Apenas apps React 18 + Tailwind 3.4.1 + shadcn/ui multi-tela com estado. | [`SKILL.md`](./skills/web-artifacts-builder/SKILL.md) |
| `canvas-design` | Peças gráficas estáticas em `.png`/`.pdf` usando fontes de `canvas-fonts/`. | [`SKILL.md`](./skills/canvas-design/SKILL.md) |
| `algorithmic-art` | Arte generativa interativa em p5.js (saída `.md` + HTML/JS). | [`SKILL.md`](./skills/algorithmic-art/SKILL.md) |
