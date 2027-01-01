# Threat Model — Modelo de Ameaças

## Ativos Críticos
- Credenciais de API e chaves de serviços externos (`service_role`, gateways, LLMs).
- Dados isolados por cliente (`tenant_id`).
- Fluxos financeiros, webhooks e quotas de uso.

## Principais Ameaças e Mitigações
| Ameaça | Vetor | Mitigação |
| :--- | :--- | :--- |
| Acesso *cross-tenant* | IDOR em rotas de API ou RLS ausente/permissivo | Escopo obrigatório por `tenant_id`/`auth.uid()` + testes de integração de acesso indevido |
| Vazamento de segredos | Variáveis `NEXT_PUBLIC_`, `VITE_` ou `EXPO_PUBLIC_` com chaves secretas | Auditoria periódica de `.env` e rotação imediata de chaves expostas |
| Execução duplicada | Reenvio de webhook ou duplo clique | Tabela de eventos com chave única + `Idempotency-Key` |
| Race condition | Requisições simultâneas em recurso limitado | Constraint única, update atômico ou `SELECT ... FOR UPDATE` |
| Manipulação de valores no front | DevTools alterando preço, plano ou papel | Recálculo completo no backend ignorando valores do cliente |
