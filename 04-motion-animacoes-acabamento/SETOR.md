# Setor 04 — Motion, Animações & Acabamento (Emil Kowalski)

Este setor centraliza as **13 skills web de engenharia de movimento, coreografia, gestos táteis e polimento de UI** inspiradas na filosofia de **Emil Kowalski**, garantindo interações fluidas, interruptíveis e dentro do orçamento de frames (60/120 fps).

> Para animações específicas de **React Native / Expo**, mobile nativo web e Swift, consulte o **Setor 05** ([`../05-react-nextjs-mobile/SETOR.md`](../05-react-nextjs-mobile/SETOR.md)).  
> Para **stress-test visual de casos extremos** (`break-ui`), consulte o **Setor 07** ([`../07-qa-browser-testes/SETOR.md`](../07-qa-browser-testes/SETOR.md)).

## Regras do Setor
- [`regras/protocolo-motion-e-acabamento.md`](./regras/protocolo-motion-e-acabamento.md) — Fluxo de decisão para adicionar, coreografar, auditar ou remover animações sem deixar o app lento.

## Skills do Setor (`skills/`) — 13 Skills

| Skill | Especialidade | Arquivo Principal |
| :--- | :--- | :--- |
| `emil-design-eng` | Filosofia completa de UI polish: estados hover/press, origem de popover, timing de tooltip, `clip-path`, transições vs keyframes. | [`SKILL.md`](./skills/emil-design-eng/SKILL.md) |
| `apple-design` | Princípios de interfaces fluidas Apple adaptados para a web: springs interruptíveis, profundidade, materiais translúcidos e tipografia óptica. | [`SKILL.md`](./skills/apple-design/SKILL.md) |
| `animate` | Decisão e implementação de uma animação do zero (propósito, ferramenta, curva/duração, interrupção e saída). | [`SKILL.md`](./skills/animate/SKILL.md) |
| `choreograph` | Coordenação de múltiplos elementos animando juntos (staggers, entradas de hero, morphs, `AnimatePresence`). | [`SKILL.md`](./skills/choreograph/SKILL.md) |
| `gestures` | Gestos que acompanham o dedo 1:1 (drag, swipe-to-dismiss, drawers/sheets, snap points, Vaul, pull-to-refresh). | [`SKILL.md`](./skills/gestures/SKILL.md) |
| `animation-performance` | Mantém motion em propriedades *composite-only* (`transform`/`opacity`), evita jank e gerencia layers GPU (`will-change`). | [`SKILL.md`](./skills/animation-performance/SKILL.md) |
| `animation-vocabulary` | Dicionário reverso de termos exatos de motion ("efeito elástico no popover" -> Pop in, rubber-banding, etc.). | [`SKILL.md`](./skills/animation-vocabulary/SKILL.md) |
| `find-animation-opportunities` | Varredura read-only que identifica onde a UI se beneficia de movimento e barra animações desnecessárias. | [`SKILL.md`](./skills/find-animation-opportunities/SKILL.md) |
| `improve-animations` | Auditoria sênior de motion no projeto com plano priorizado para execução posterior. | [`SKILL.md`](./skills/improve-animations/SKILL.md) |
| `review-animations` | Code review rigoroso de animações contra a barra de qualidade de design engineering. | [`SKILL.md`](./skills/review-animations/SKILL.md) |
| `remove-animations` | Remove animações que atrapalham frequência de uso, atalhos de teclado ou fluxos de trabalho rápidos. | [`SKILL.md`](./skills/remove-animations/SKILL.md) |
| `ask-emil` | Roteador rápido para escolher a skill exata de motion/UI dentro do pacote Emil Kowalski. | [`SKILL.md`](./skills/ask-emil/SKILL.md) |
| `ask-sonner` | Guia especializado da biblioteca `sonner` (setup `<Toaster>`, toasts de promise/loading, dark mode, empilhamento sobre modais). | [`SKILL.md`](./skills/ask-sonner/SKILL.md) |
