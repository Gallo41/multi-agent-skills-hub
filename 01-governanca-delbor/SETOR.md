# Setor 01 — Governança Delbor, Descoberta de Nicho & Padrão Operacional

Este setor centraliza as **regras obrigatórias de operação e descoberta em todos os projetos da Delbor** (descoberta de nicho com `CONTEXT.md`, gestão de sprints incrementais, versionamento Git automático, inicialização de novos projetos e integração entre múltiplas IAs).

## Mapa do Setor

| Documento | Escopo / Quando Consultar |
| :--- | :--- |
| [`skills/niche-discovery/SKILL.md`](./skills/niche-discovery/SKILL.md) | **Descoberta de Nicho & Contextualização**: pesquisa rotina real, jargões, concorrentes, regras fiscais brasileiras e gera o `CONTEXT.md`. |
| [`regras/sprint-10-porcento.md`](./regras/sprint-10-porcento.md) | Planejamento em 10 marcos (10% a 100%), espelhamento `Sprint atual.md` <-> `task.md` <-> Central do Operador e tabela de checkpoints. |
| [`regras/git-auto-sync.md`](./regras/git-auto-sync.md) | Hook `.githooks/post-commit`, script `git-auto-sync.ps1`, push obrigatório por marco e lista estrita de arquivos proibidos. |
| [`regras/onboarding-projetos.md`](./regras/onboarding-projetos.md) | Padronização de projetos novos ou sem estrutura Delbor via `setup-delbor-project.ps1` e `C:\Users\Gallo\Documents\Projeto Padrão\`. |
| [`regras/ecossistema-multi-ia.md`](./regras/ecossistema-multi-ia.md) | Integração compartilhada entre Antigravity, Claudinho, OpenCode, Codex, OmniRoute (`localhost:20128/v1`) e Obsidian. |

## Relação com Outros Setores
- Após a geração do `CONTEXT.md` com `niche-discovery`, o projeto entra na esteira de engenharia (**Setor 02**), UI Design (**Setor 03**), Motion (**Setor 04**) e QA no navegador (**Setor 07**).
- O pilar **Graphify** da Governança Delbor e a aceleração **`agy-fast`** ficam no **Setor 08** ([`../08-automacao-ia-conhecimento/regras/protocolo-graphify-global-e-projetos.md`](../08-automacao-ia-conhecimento/regras/protocolo-graphify-global-e-projetos.md)).
