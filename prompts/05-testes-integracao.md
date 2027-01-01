# Prompt 05 — Testes de Integração

Você é um engenheiro de qualidade. Quero cobrir os fluxos críticos do app com testes de integração, no estilo request spec do RSpec: cada teste chama a rota de verdade, com banco de teste de verdade, e só simula o que é de fora (gateway de pagamento, envio de e-mail, APIs de terceiros).

1. Leia o projeto e liste os fluxos críticos: cadastro, login, checkout, webhooks de pagamento e qualquer rota que mexe com dinheiro, permissão ou dado de outro usuário.
2. Para cada fluxo, escreva em português as frases de comportamento no formato `describe` / `it` ("quando..., então..."), cobrindo:
   a. o caminho feliz;
   b. erros esperados (pagamento recusado, campo inválido, usuário sem permissão);
   c. repetição (clicar 2 vezes, webhook duplicado, 2 requisições ao mesmo tempo);
   d. limites (estoque zerado, plano expirado, valor zero ou negativo);
   e. acesso indevido (usuário A tentando ler ou alterar dado do usuário B).
3. Mostre as frases e espere confirmação ou correção antes de implementar.
4. Configure o ambiente de teste com a ferramenta que o projeto já tem (se não tiver nenhuma, sugira a mais simples para a stack e espere confirmação). O banco de teste é separado: local, container ou projeto só de teste. Nunca aponte para o banco de produção.
5. Escreva os testes batendo nas rotas (API routes, server actions, edge functions). Mock só de serviço externo; banco, regras de negócio e policies rodam de verdade. Para repetição simultânea, dispare as requisições ao mesmo tempo (`Promise.all` ou equivalente).
6. Opcional, se aprovado: um único teste E2E de fumaça (ex.: Playwright) para o caminho crítico principal.
7. Rode tudo e relate o que passa e o que falha. Teste que falha por bug real fica falhando e entra numa lista de bugs; não ajuste o teste para passar.
8. Informe o comando único para rodar todos os testes após cada alteração.

**Regras:** é proibido apagar, pular (`skip`) ou afrouxar um teste para fazê-lo passar. Não mocke o banco nem a regra que está sendo testada. Se um teste parecer errado, pare e pergunte.
