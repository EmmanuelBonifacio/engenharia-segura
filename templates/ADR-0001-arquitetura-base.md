# ADR-0001: Arquitetura Base e Isolamento Multi-Tenant

- **Status:** Proposto
- **Data:** 2027-01-01

## Contexto
Definir os padrões mínimos de segurança, concorrência e observabilidade antes de implementar novas features ou integrar módulos em projetos SaaS.

## Decisão
1. Toda consulta e mutação em recursos de clientes deve filtrar explicitamente por `tenant_id` / `user_id` no servidor e via RLS quando exposto por API.
2. Proteções de concorrência (quotas, ativações, cobranças) são garantidas no banco de dados (unique constraints, updates atômicos ou `FOR UPDATE`).
3. Eventos externos (webhooks) passam por validação de assinatura com corpo bruto e registro em tabela de idempotência.
4. Código organizado em 3 camadas simples: UI, Regra de negócio e Dados/Integrações.

## Consequências
- Menor risco de vazamento *cross-tenant* e cobrança/execução duplicada.
- Evita infraestrutura desnecessária (ex.: Redis apenas para lock simples).
