# Guia Multi-Agente (Gemini, Codex, Cursor e outros)

Este documento define o protocolo único de engenharia segura deste repositório. Qualquer agente de código ou assistente conectado ao workspace deve seguir estas diretrizes.

## Núcleo Compartilhado
- **Skill principal:** `.claude/skills/seguranca-e-fundamentos/SKILL.md`
- **Referências:**
  - `.claude/skills/seguranca-e-fundamentos/references/fundamentos.md`
  - `.claude/skills/seguranca-e-fundamentos/references/mapa-skills.md`
  - `.claude/skills/seguranca-e-fundamentos/references/fluxo-multi-agente.md`
- **Prompts executáveis:** `prompts/00-auditoria-geral.md` até `prompts/05-testes-integracao.md`
- **Templates:** `templates/AUDITORIA.md`, `templates/ADR-0001-arquitetura-base.md`, `templates/threat-model.md`
- **Checklist pré-deploy:** `checklists/pre-deploy.md`

## Regras Obrigatórias
1. **Relatório antes da ação:** em auditorias, opere em modo somente-leitura e entregue `AUDITORIA.md` antes de editar código.
2. **Ordem de blindagem:** `05 (Testes) → 03 (Cliente/Segredos/RLS) → 01 (Race Condition) & 02 (Idempotência) → 04 (Separação de Responsabilidades)`.
3. **Banco de teste isolado:** nunca execute testes ou migrations destrutivas contra produção.
4. **Isolamento de tarefas:** use uma branch ou Git Worktree por tarefa e mantenha no máximo 3–4 execuções paralelas simultâneas.
5. **Revisão de diff:** sempre revise o `git diff`, métricas de carregamento (quando houver UI) e *smoke test* em ambiente *beta* antes de fazer *merge*.
