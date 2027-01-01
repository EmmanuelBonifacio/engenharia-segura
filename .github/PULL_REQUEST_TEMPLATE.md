## O que foi feito
- [ ] Descreva brevemente a mudança e o escopo.

## Checklist de Segurança e Fundamentos
- [ ] Branch / Git Worktree isolada (sem commits diretos na `main`).
- [ ] Testes de integração executados contra banco de teste isolado (zero mocks no banco).
- [ ] Nenhum teste foi pulado (`skip`), apagado ou afrouxado.
- [ ] Regras de negócio, permissões e preços recalculados no servidor.
- [ ] Nenhum segredo exposto em variáveis públicas (`NEXT_PUBLIC_`, `VITE_`, `EXPO_PUBLIC_`).
- [ ] Webhooks e chamadas financeiras protegidos com idempotência e assinatura validada.
- [ ] `git diff` revisado e *smoke test* validado em *beta*/preview.
