# Fluxo Multi-Agente com Workspaces e Git Worktrees

Diretrizes operacionais para rodar tarefas em paralelo sem conflito de branches nem perda de contexto:

## 1. Isolamento com Git Worktrees
- Cada tarefa paralela roda em uma **Git Worktree** própria (pasta/branch isolada).
- Evita que dois agentes editem os mesmos arquivos simultaneamente na mesma árvore local.
- Ao concluir, abra Pull Request a partir da worktree para revisão antes do merge.

## 2. Gestão de Contexto e Modelos
- **Mantenha no máximo 3–4 workspaces paralelos** ativos para evitar perda de controle do escopo.
- Ao finalizar o planejamento de uma feature, faça commit do plano e inicie uma **sessão limpa** para implementação — sessões muito longas degradam a qualidade das respostas.
- Delegue subtarefas paralelas bem especificadas (ex.: componentes independentes ou rotas isoladas) para modelos mais leves/rápidos quando aplicável.
- Alterne entre agentes conforme o limite de cota ou especialidade da tarefa.

## 3. TDD Seletivo
- **Ative TDD estrito** em módulos críticos (pagamentos, permissões, cálculos centrais, isolamento multi-tenant).
- **Evite TDD pesado o tempo todo** em tarefas puramente visuais ou simples, pois eleva o consumo de tokens e o tempo de execução.

## 4. Validação em Camadas (antes de produção)
1. **Revisão de diff:** inspecione mudanças buscando falhas bobas de segurança e regressões.
2. **Performance e renderização (UI):** valide carregamento/LCP (ex.: Lighthouse) antes de publicar páginas públicas.
3. **Smoke test em preview/beta:** execute testes no navegador (ex.: Playwright) em ambiente isolado de produção.
