# Instruções do Projeto (Claude Code)

Este repositório utiliza a skill `seguranca-e-fundamentos` localizada em `.claude/skills/seguranca-e-fundamentos/SKILL.md`.

## Regras Globais
- Em tarefas de auditoria, revisão, segurança, pagamentos, webhooks, RLS, concorrência, testes ou refatoração, ative e siga rigorosamente `.claude/skills/seguranca-e-fundamentos/SKILL.md`.
- **Nunca altere arquivos nem rode migrations** antes de apresentar o plano/relatório e receber aprovação explícita.
- **Trabalhe em branch ou Git Worktree separada.** Nunca commite direto na `main`.
- **Banco primeiro:** não proponha Redis, filas ou locks em memória quando uma constraint única, operação atômica ou `SELECT ... FOR UPDATE` no banco resolver.
- **Testes reais:** nunca mocke o banco de dados em testes de integração e nunca aponte testes para o banco de produção. É proibido apagar, pular (`skip`) ou afrouxar testes.

## Fluxo Padrão
1. Auditoria somente-leitura: `prompts/00-auditoria-geral.md`
2. Testes de integração: `prompts/05-testes-integracao.md`
3. Fronteira cliente/servidor, segredos e RLS: `prompts/03-nao-confie-no-cliente.md`
4. Race condition e idempotência: `prompts/01-race-condition.md` e `prompts/02-idempotencia.md`
5. Refatoração segura em camadas simples: `prompts/04-separacao-responsabilidades.md`
6. Checklist final antes de PR/deploy: `checklists/pre-deploy.md`
