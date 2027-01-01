# Os 5 Fundamentos de Engenharia Segura

## Ordem de Execução
1. **Testes de integração (`prompts/05-testes-integracao.md`)** — trava o comportamento atual antes de alterar código.
2. **Nunca confie no cliente (`prompts/03-nao-confie-no-cliente.md`)** — fecha brechas de regras no front, segredos expostos e RLS.
3. **Race condition (`prompts/01-race-condition.md`) e Idempotência (`prompts/02-idempotencia.md`)** — protege dinheiro, quotas, estoque e webhooks.
4. **Separação de responsabilidades (`prompts/04-separacao-responsabilidades.md`)** — refatora em camadas simples com os testes protegendo.

## Resumo por Fundamento
- **Race condition:** resolva no banco com constraint única, operação atômica (`WHERE qtd > 0`) ou `SELECT ... FOR UPDATE`. Evite adicionar Redis/locks em memória quando o banco basta.
- **Idempotência:** persista `event_id` em tabela com chave única, valide assinatura com corpo bruto e envie `Idempotency-Key` (UUID v4) nas chamadas ao gateway.
- **Nunca confie no cliente:** recalcule regras no backend, remova segredos de variáveis `NEXT_PUBLIC_`/`VITE_`/`EXPO_PUBLIC_` e revise policies de RLS linha a linha.
- **Separação de responsabilidades:** divida arquivos grandes em **UI**, **Regra de negócio** e **Dados/Integrações externas**, evitando over-engineering.
- **Testes de integração:** request specs em `describe`/`it` com banco de teste real isolado (nunca produção) e mocks apenas em APIs externas.
