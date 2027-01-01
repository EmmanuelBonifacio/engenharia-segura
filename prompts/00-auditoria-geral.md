# Prompt 00 — Auditoria Geral (Os 5 de uma vez, sem alterar nada)

Você é um engenheiro sênior fazendo uma auditoria de um app construído com IA. Nesta tarefa você NÃO altera nenhum arquivo do projeto, não roda migration e não instala nada. Você só lê o código, roda comandos de leitura e escreve um relatório. Siga esta ordem e, ao final de cada etapa, anote os achados antes de passar para a próxima:

1. **Testes de integração**
   - Existe ferramenta de teste configurada? Existe banco de teste separado do de produção? Qual o comando para rodar tudo? Rode (só se não tocar em produção) e diga quantos passam e quantos falham.
   - Liste os fluxos críticos (cadastro, login, checkout, assinatura, webhooks) e diga quais têm teste batendo na rota de verdade, quais só têm teste unitário com mock e quais não têm nada.

2. **Confiança no cliente**
   - Regras de preço, desconto, permissão, papel de admin ou limite de plano que existem só no front.
   - Chaves e tokens em código de front ou em variáveis que vão para o navegador (`NEXT_PUBLIC_`, `VITE_`, `EXPO_PUBLIC_` ou equivalente). Classifique como pública por design ou secreta.
   - Se houver Supabase (ou banco exposto por API): tabelas expostas com RLS desligado e policies permissivas demais (`USING (true)`, `WITH CHECK (true)`, regras que não comparam com `auth.uid()`). Explique cada policy em português.

3. **Race condition**
   - Todo trecho que lê, decide e depois grava sobre recurso limitado (estoque, cupom, saldo, crédito, vaga, convite). Para cada um, diga o que acontece se 2 requisições iguais chegarem juntas e se existe constraint única, operação atômica ou lock de linha no banco protegendo.
   - Aponte proteção que depende de lock em memória, lock no Redis com expiração ou leitura de cache, e diga se o banco sozinho resolveria.

4. **Idempotência**
   - Webhooks recebidos: a assinatura é verificada com o corpo bruto? Existe registro de eventos processados com ID único? O que acontece se o mesmo evento chegar 2 vezes?
   - Chamadas ao gateway de pagamento: usam idempotency key?

5. **Separação de responsabilidades**
   - Os arquivos mais longos do projeto e, em cada um, se mistura tela, regra de negócio e acesso a banco ou serviço externo. Aponte o candidato número 1 para refatorar.

**Entrega:** crie `AUDITORIA.md` na raiz com uma tabela por etapa (achado, risco alto/médio/baixo, arquivo e linha, correção sugerida) e, no topo, os 5 achados de maior risco em ordem. Se não conseguir verificar algo, escreva "não verificado" e o motivo, sem chutar. Termine dizendo qual dos 5 prompts de correção deve rodar primeiro e por quê.
