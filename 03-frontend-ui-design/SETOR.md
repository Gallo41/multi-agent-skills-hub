# Setor 03 — Frontend, UI Design, Anti-Slop, Design Systems & Figma

Este setor concentra a direção visual, tipografia, layouts, eliminação de "AI slop", bibliotecas de componentes, integração com Figma, prototipação rápida e mídia visual.

> Para **animações, coreografia e acabamento tátil**, consulte o **Setor 04** ([`../04-motion-animacoes-acabamento/SETOR.md`](../04-motion-animacoes-acabamento/SETOR.md)).  
> Para **performance React/Next.js/Mobile**, consulte o **Setor 05** ([`../05-react-nextjs-mobile/SETOR.md`](../05-react-nextjs-mobile/SETOR.md)).

## Regras do Setor
- [`regras/matriz-decisao-visual.md`](./regras/matriz-decisao-visual.md) — Como combinar `impeccable`, `design-taste-frontend`, `anti-ui-slop`, `thinkui-anti-slop`, `antiwebslop`, `ui-component-libraries`, `figma-context` e `pocket-design`.
- [`regras/compatibilidade-windows-ui.md`](./regras/compatibilidade-windows-ui.md) — Execução obrigatória via Git Bash + `pnpm` para `web-artifacts-builder` no Windows.

## Skills do Setor (`skills/`) — 20 Skills

### A. Combate Direto a AI Slop, Direção Visual & Tipografia
| Skill | Especialidade | Arquivo Principal |
| :--- | :--- | :--- |
| `impeccable` | `v4.12.0`: tipografia, layouts, modos (`Persuade`, `Operate`, `Read`, `Experience`), detector de slop e 24 comandos (`polish`, `critique`, `audit`, `typeset`, `layout`, `bolder`, `quieter`, `distill`, `harden`). | [`SKILL.md`](./skills/impeccable/SKILL.md) |
| `anti-ui-slop` | `v1.3.1` (`uizze`): elimina UI genérica com playbooks locais (`new-work`, `operate`, `polish`, `distill`, `audit`, `overdrive`), contrato de design, cobertura de estados e finish gate rigoroso. | [`SKILL.md`](./skills/anti-ui-slop/SKILL.md) |
| `thinkui-anti-slop` | Gate anti-slop em 6 passos: 4 estados obrigatórios (`Empty`, `Loading`, `Error`, `Overflow`), proibição de dados fictícios (`John Doe`/`Acme`), hierarquia de elemento dominante e checagem visual. | [`SKILL.md`](./skills/thinkui-anti-slop/SKILL.md) |
| `thinkui` | Guia de consulta orientada a decisões para telas reais via MCP remoto `https://thinkui.xyz/mcp` (requer chave em `thinkui.xyz/account`). | [`SKILL.md`](./skills/thinkui/SKILL.md) |
| `design-taste-frontend` | `tasteskill v2.5.1`: sites profissionais completos com `starter.html`, `system.css`, fotos curadas, ícones reais e finish gate (`gate.mjs` / `consistency.mjs`); inclui módulos `references/app-screens/` para dashboards. | [`SKILL.md`](./skills/design-taste-frontend/SKILL.md) |
| `frontend-design` | Direção estética autêntica e interfaces web de produção. | [`SKILL.md`](./skills/frontend-design/SKILL.md) |
| `gemini-frontend-design` | Guia Google Gemini: estética sob medida (anti-bege/neon), disciplina estrita de 3 tamanhos tipográficos e abandono de hero split 50/50. | [`SKILL.md`](./skills/gemini-frontend-design/SKILL.md) |
| `antiwebslop` | Catálogo de 68 anti-patterns visuais, política de reparar em vez de apenas apagar elementos (`repair-not-remove.md`) e linter (`slop-lint.mjs`). | [`SKILL.md`](./skills/antiwebslop/SKILL.md) |

### B. Bibliotecas de UI, Figma, Tokens & Assets
| Skill | Especialidade | Arquivo Principal |
| :--- | :--- | :--- |
| `ui-component-libraries` | Catálogo das 10 bibliotecas e registries essenciais (shadcn/ui, Coss UI, Kibo UI, Bencho, Radix, Magic UI, Preline, React Bits, Aceternity, Tactile). | [`SKILL.md`](./skills/ui-component-libraries/SKILL.md) |
| `pick-ui-library` | Escolha curada de bibliotecas especializadas (drawers Vaul, toasts Sonner, command menus, OTP, drag & drop, charts, virtualização). | [`SKILL.md`](./skills/pick-ui-library/SKILL.md) |
| `figma-context` | Ponte com o servidor MCP `figma` (`GLips/Figma-Context-MCP`) para ler layouts, tokens e baixar assets diretamente de links do Figma. | [`SKILL.md`](./skills/figma-context/SKILL.md) |
| `pocket-design` | Servidor MCP (`pocket-design`): ícones SVG, Google Fonts/Fontshare, shadcn/React Bits, easings, paletas OKLCH e contraste WCAG/APCA. | [`SKILL.md`](./skills/pocket-design/SKILL.md) |
| `theme-factory` | Aplicação de 10 temas prontos (`themes/*.md`) ou criação de tema customizado. | [`SKILL.md`](./skills/theme-factory/SKILL.md) |

### C. Auditoria, Prototipação & Mídia Generativa
| Skill | Especialidade | Arquivo Principal |
| :--- | :--- | :--- |
| `web-design-guidelines` | `v1.1.0` (Vercel): auditoria de acessibilidade, UX e diretrizes Web Interface com regras locais em `references/command.md`. | [`SKILL.md`](./skills/web-design-guidelines/SKILL.md) |
| `writing-guidelines` | Tom de voz, microcopy e diretrizes de escrita em interfaces web. | [`SKILL.md`](./skills/writing-guidelines/SKILL.md) |
| `prototype` | Gera múltiplas versões visualmente distintas do mesmo componente atrás de um seletor interativo ao vivo. | [`SKILL.md`](./skills/prototype/SKILL.md) |
| `learn-taste` | Transforma correções de design da sessão em regras permanentes (`DESIGN.md`, skill ou lint). | [`SKILL.md`](./skills/learn-taste/SKILL.md) |
| `web-artifacts-builder` | Apenas apps React 18 + Tailwind 3.4.1 + shadcn/ui multi-tela com estado. | [`SKILL.md`](./skills/web-artifacts-builder/SKILL.md) |
| `canvas-design` | Peças gráficas estáticas em `.png`/`.pdf` usando fontes de `canvas-fonts/`. | [`SKILL.md`](./skills/canvas-design/SKILL.md) |
| `algorithmic-art` | Arte generativa interativa em p5.js (saída `.md` + HTML/JS). | [`SKILL.md`](./skills/algorithmic-art/SKILL.md) |
