---
name: ui-component-libraries
description: Catálogo e guia prático das 10 principais bibliotecas e registries modernos de UI (shadcn/ui, Coss UI, Kibo UI, Bencho, Radix UI Primitives, Magic UI, Preline UI, React Bits, Aceternity UI, Tactile UI). Instruções para a IA selecionar a biblioteca certa, comandos de instalação e componentes prontos sem inventar botões ou interfaces do zero.
---

# UI Component Libraries & Modern Registries

O **ui-component-libraries** é a referência obrigatória para todo desenvolvimento de interface no ecossistema Delbor. 

> **Regra de Ouro:** **Pare de inventar botões, inputs, modais e cards do zero.**  
> Utilize componentes testados, acessíveis e com design de alto padrão a partir dos 10 registries consolidados do ecossistema moderno.

---

## Matriz de Seleção Rápida (Qual Usar e Quando)

| Necessidade da Interface | Biblioteca Recomendada | Por que usar | Comando / Acesso |
| :--- | :--- | :--- | :--- |
| **Base de Aplicação / Formulários / Modais** | **shadcn/ui** | O padrão da indústria. Código 100% seu, acessível e baseado em Radix + Tailwind. | `npx shadcn@latest add <comp>` |
| **Agendamento / Workflows Densos** | **Coss UI** | O design system do Cal.com sobre Base UI. Ideal para calendários, filtros e dados densos. | `coss.com/ui` |
| **Upload, Inputs de IA & Tabelas Complexas** | **Kibo UI** | O que falta no shadcn básico: dropzones com preview, inputs para chat de IA e kanbans. | `npx shadcn@latest add "https://kibo-ui.com/r/<comp>.json"` |
| **Microinterações Refinadas** | **Bencho** | 150+ animações e estados táteis organizados por clique, hover e arrastar. | `bencho.dev` |
| **Primitivas Headless sem Estilo** | **Radix Primitives** | Componentes acessíveis WAI-ARIA com zero estilização embutida. O design é 100% seu. | `npm i @radix-ui/react-<primitive>` |
| **Seções Animadas de Landing Page** | **Magic UI** | Bento grids, animated beams, marquees e bordas brilhantes prontas com Framer Motion. | `npx shadcn@latest add "https://magicui.design/r/<comp>.json"` |
| **Tailwind Puro (Sem React Obrigatório)** | **Preline UI** | 200+ blocos em Tailwind puro. Excelente para HTML estático, Vue, Svelte e Delphi Web. | `npm i preline` ou copy-paste |
| **Efeitos de Texto & Fundos Dinâmicos** | **React Bits** | Textos animados (BlurText, SplitText), fundos em shader (Aurora, Waves) e efeitos magnéticos. | Via MCP `pocket-design` ou `reactbits.dev` |
| **Hero Sections Virais & Efeitos 3D** | **Aceternity UI** | Efeitos chamativos: 3D card tilt, MacBook scroll, partículas e tracing beams. | `npx shadcn@latest add "https://ui.aceternity.com/r/<comp>.json"` |
| **Sensação de Hardware / Skeuomorfismo** | **Tactile UI** | Componentes que se sentem como hardware de verdade: dials rotatórios, switches mecânicos. | `tactileui.dev` |

---

## Como Integrar com as Ferramentas do Projeto

### 1. Via Servidor MCP `pocket-design` (Zero digitação de código)
O servidor MCP `pocket-design` (instalado no Setor 03) já se conecta diretamente a vários desses registries. Você pode pedir à IA:
- *"Busque componentes de diálogo no shadcn"* -> `search_components({"query": "dialog", "registries": ["shadcn"]})`
- *"Pegue o código do BlurText do React Bits"* -> `get_component({"name": "BlurText-TS-TW", "registry": "reactbits"})`

### 2. Via CLI `shadcn` (Instalação Direta)
Quase todas as bibliotecas modernas adotaram o formato oficial do `shadcn registry`. Basta instalar diretamente com o link do componente:
```bash
# Componente do Kibo UI (File upload com dropzone)
npx shadcn@latest add "https://kibo-ui.com/r/dropzone.json"

# Componente do Magic UI (Bento Grid animado)
npx shadcn@latest add "https://magicui.design/r/bento-grid.json"

# Componente do Aceternity UI (3D Card)
npx shadcn@latest add "https://ui.aceternity.com/r/3d-card.json"
```

---

## Anti-Padrões Proibidos para a IA

1. **PROIBIDO inventar botões crus:**
   - ❌ Errado: `<button className="px-4 py-2 bg-blue-600 text-white rounded hover:bg-blue-700">Clique aqui</button>`
   - ✅ Correto: Importar `<Button variant="default" size="default">` do shadcn ou Coss UI com estados de foco, hover, disabled e acessibilidade WAI-ARIA.
2. **PROIBIDO criar upload de arquivo feio:**
   - ❌ Errado: `<input type="file" />` cru que quebra em mobile.
   - ✅ Correto: Usar o dropzone do **Kibo UI** com drag-and-drop, indicador de progresso e preview de imagem.
3. **PROIBIDO landing page estática sem ritmo:**
   - ❌ Errado: 3 colunas de texto sem contraste nem movimento.
   - ✅ Correto: Utilizar o Bento Grid do **Magic UI** ou Hero animado com **React Bits / Aceternity UI**.
4. **PROIBIDO ignorar o tema do projeto:**
   - Todo componente adicionado deve herdar as variáveis CSS de cor (`hsl(var(--primary))`, tokens do `theme-factory` ou OKLCH do `pocket-design`).

---

## Guia Completo por Biblioteca
Para documentação detalhada de cada biblioteca, consulte o índice em [`references/registry-index.md`](references/registry-index.md).