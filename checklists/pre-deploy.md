# Checklist Pré-Deploy

- [ ] Todos os testes de integração passam no banco de teste isolado (zero mocks no banco).
- [ ] Nenhum teste foi pulado (`skip`), apagado ou afrouxado.
- [ ] Nenhuma chave secreta (`service_role`, tokens de gateway, LLM) está em variáveis públicas (`NEXT_PUBLIC_`, `VITE_`, `EXPO_PUBLIC_`).
- [ ] Todas as tabelas expostas têm RLS ativo e policies revisadas (sem `USING (true)` ou `WITH CHECK (true)` indevido).
- [ ] Regras de preço, desconto, permissão e limites de plano são recalculadas no servidor.
- [ ] Webhooks validam assinatura com corpo bruto e persistem `event_id` único.
- [ ] Operações de ler-decidir-gravar possuem constraint única, operação atômica ou `FOR UPDATE`.
- [ ] Migrations foram revisadas antes da execução em produção.
- [ ] Revisão de `git diff` concluída sem alterações fora do escopo.
- [ ] Métricas de carregamento/LCP verificadas em páginas públicas (ex.: Lighthouse) e *smoke test* rodado em ambiente *beta*/preview.
- [ ] Alterações realizadas em branch ou Git Worktree separada com PR revisado.
