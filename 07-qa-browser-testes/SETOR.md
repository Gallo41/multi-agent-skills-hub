# Setor 07 — QA, Navegador em Tempo Real & Testes E2E

Este setor centraliza a verificação real de aplicações web no navegador usando **Playwright** (`playwright-cli` + MCP `@playwright/mcp`), **Agent Browser** e **Stress Testing de UI** (`break-ui`).

## Regras do Setor
- [`regras/protocolo-qa-navegador.md`](./regras/protocolo-qa-navegador.md) — Quando usar `playwright-cli` vs `@playwright/mcp` vs `agent-browser` vs `break-ui`.

## Skills do Setor (`skills/`) — 3 Skills

| Skill | Especialidade | Arquivo Principal |
| :--- | :--- | :--- |
| `playwright-cli` | Automação e testes E2E em tempo real via CLI (`@playwright/cli` v0.1.25) e MCP `@playwright/mcp` (snapshots de acessibilidade, traces, mocking, vídeos). | [`SKILL.md`](./skills/playwright-cli/SKILL.md) |
| `agent-browser` | Automação headless/interativa de navegador via CLI/MCP (`agent-browser`), snapshots rápidos e verificação de fluxos. | [`SKILL.md`](./skills/agent-browser/SKILL.md) |
| `break-ui` | Stress-test de interface com dados de pior caso (nomes gigantes, e-mails sem quebra, listas vazias, emojis, números extremos) atrás de toggle `Demo data / Worst case`. | [`SKILL.md`](./skills/break-ui/SKILL.md) |
