# Índice Técnico das 10 Bibliotecas & Registries de UI

Este guia mapeia os comandos de CLI, endpoints de registry, pacotes npm e casos de uso específicos das 10 bibliotecas essenciais para interfaces modernas.

---

## 1. shadcn/ui (`ui.shadcn.com`)
- **Padrão da Indústria:** Código seu, 100% customizável, baseado em Radix UI + Tailwind CSS.
- **Comando de Instalação:**
  ```bash
  npx shadcn@latest init
  npx shadcn@latest add <componente> # ex: button, dialog, dropdown-menu, sheet
  ```
- **Quando Usar:** Base de todo projeto React/Next.js. Componentes essenciais de formulário, layout, modais e navegação.

---

## 2. Coss UI (`coss.com/ui`)
- **Origem:** O design system oficial do Cal.com, aberto para a comunidade.
- **Diferencial:** Construído sobre o `@base-ui-components/react` (novo headless da equipe do MUI), focado em interfaces densas de agendamento, calendário, switches e workflows complexos.
- **Stack:** Base UI + Tailwind CSS.
- **Quando Usar:** Aplicações de agendamento, calendários, dashboards de produtividade com alta densidade de informação.

---

## 3. Kibo UI (`kibo-ui.com`)
- **Diferencial:** Resolve o que o shadcn básico não traz pronto.
- **Componentes-Chave:**
  - `ai-input` / `prompt-input`: Caixas de chat para IAs com comandos e auto-resize.
  - `data-table-advanced`: Tabelas com construtor de filtros visuais, agrupamento e ordenação.
  - `dropzone` / `file-upload`: Áreas de upload de arquivos com preview, drag & drop e validação.
  - `kanban`: Quadros de cartões com drag-and-drop.
- **Comando de Instalação (compatível com shadcn CLI):**
  ```bash
  npx shadcn@latest add "https://kibo-ui.com/r/<componente>.json"
  ```
- **Quando Usar:** Interfaces que precisam de upload avançado, inputs para agentes de IA e tabelas analíticas complexas.

---

## 4. Bencho (`bencho.dev`)
- **Diferencial:** Biblioteca focada em microinterações refinadas (150+ animações e estados táteis).
- **Categorias:**
  - *Click / Tap:* Feedback tátil visual, botões magnéticos, expansão elástica.
  - *Hover:* Efeitos de reflexo (*shine*), bordas com gradiente dinâmico, preview cards flutuantes.
  - *Drag & Gesture:* Gestos suaves de arrastar, pull-to-refresh, swipers táteis.
- **Quando Usar:** Adicionar "feeling de aplicativo nativo" e microinterações de alto padrão sem programar física do zero.

---

## 5. Radix UI Primitives (`radix-ui.com/primitives`)
- **Diferencial:** Primitivas headless não-estilizadas com acessibilidade WAI-ARIA completa, navegação por teclado e gerenciamento de foco impecáveis.
- **Comando de Instalação:**
  ```bash
  npm install @radix-ui/react-<primitive>
  # ex: @radix-ui/react-dialog @radix-ui/react-tooltip @radix-ui/react-popover
  ```
- **Quando Usar:** Quando o design exige controle visual 100% customizado, sem classes padrão do shadcn, mas com acessibilidade e teclado garantidos.

---

## 6. Magic UI (`magicui.design`)
- **Diferencial:** Componentes e seções de landing page animados com Framer Motion e Tailwind.
- **Componentes Famosos:**
  - `bento-grid`: Grids de apresentação estilo Apple/Linear.
  - `animated-beam`: Feixes de luz conectando nós/APIs em diagramas visuais.
  - `marquee`: Carrossel infinito de logos/depoimentos.
  - `border-beam`: Bordas brilhantes dinâmicas em cards de preço.
  - `retro-grid` & `particles`: Fundos visuais hipnotizantes.
- **Comando de Instalação:**
  ```bash
  npx shadcn@latest add "https://magicui.design/r/<componente>.json"
  ```
- **Quando Usar:** Hero sections de landing pages, seções de features, páginas de vendas de SaaS.

---

## 7. Preline UI (`preline.co`)
- **Diferencial:** Mais de 200 blocos e componentes pré-construídos em Tailwind CSS puro.
- **Grande Vantagem:** Não depende obrigatoriamente de React. Funciona em HTML puro, Vue, Svelte, Laravel, Django, Rails e Delphi Web.
- **Comando de Instalação:**
  ```bash
  npm install preline
  ```
- **Quando Usar:** Projetos onde você não quer carregar a stack pesada do Radix/React ou quando precisa de blocos completos de marketing/admin em Tailwind puro.

---

## 8. React Bits (`reactbits.dev`)
- **Diferencial:** Textos animados, fundos artísticos e componentes de efeito visual para copiar e colar.
- **Componentes Famosos:**
  - *Text:* `BlurText`, `SplitText`, `DecryptedText`, `ShinyText`, `TrueFocus`.
  - *Backgrounds:* `Hyperspeed`, `Waves`, `GridDistortion`, `Iridescence`, `Aurora`.
  - *Animations:* `StarBorder`, `Magnet`, `SpotlightCard`.
- **Comando de Instalação via MCP ou shadcn CLI:**
  - Via `pocket-design` MCP: `get_component {"name": "BlurText-TS-TW", "registry": "reactbits"}`
  - Via shadcn CLI: `npx shadcn@latest add https://reactbits.dev/r/<Componente>-TS-TW.json`
- **Quando Usar:** Títulos marcantes, transições de texto que chamam atenção e fundos dinâmicos.

---

## 9. Aceternity UI (`ui.aceternity.com`)
- **Diferencial:** Os efeitos mais virais e visuais da comunidade de IA e SaaS no X (Twitter).
- **Componentes Famosos:**
  - `3d-card`: Cards com perspectiva 3D reagindo ao mouse.
  - `tracing-beam`: Linha do tempo conectada que se ilumina com o scroll.
  - `sparkles-core`: Efeito estelar dinâmico em títulos hero.
  - `wavy-background` & `aurora-background`: Fundos fluidos.
  - `macbook-scroll`: Demonstração de produto abrindo a tela de um laptop com scroll.
- **Comando de Instalação:**
  ```bash
  npx shadcn@latest add "https://ui.aceternity.com/r/<componente>.json"
  ```
- **Quando Usar:** Landing pages B2B/SaaS que precisam de impacto visual "UAU" logo no primeiro segundo.

---

## 10. Tactile UI (`tactileui.dev`)
- **Diferencial:** Estética tátil e esqueumórfica moderna, simulando hardware físico real.
- **Componentes-Chave:**
  - Knobs rotatórios de sintetizador de áudio.
  - Switches mecânicos de alavanca com clique e sombra realista.
  - Faders / Sliders verticais táteis.
  - Botões com relevo e profundidade de clique físico.
- **Quando Usar:** Softwares de áudio/música, consoles industriais, dashboards com sensação física/analógica ou produtos retro-futuristas.