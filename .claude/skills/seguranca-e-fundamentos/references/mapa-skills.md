# Catálogo de Categorias de Skills

Organização de referência para manter o ecossistema de agentes enxuto e evitar sobreposição de ferramentas:

| Bloco | Papel no Fluxo | Critério de Uso |
| :--- | :--- | :--- |
| **01. Antes de codar** | Entrevista de requisitos, spec-driven e alinhamento de escopo. | Usar em toda feature nova ou módulo crítico antes de gerar código. |
| **02. Do plano ao código** | Quebra em tarefas, reaproveitamento da codebase e isolamento em worktrees. | Priorizar simplicidade e reaproveitar o que já existe antes de criar abstrações. |
| **03. Revisão, testes e segurança** | Code review, auditoria de segurança, ADRs e threat model. | Obrigatório antes de PR em fluxos de dinheiro, autenticação ou multi-tenant. |
| **04. Coordenação de agentes** | Orquestração paralela e preservação de decisões entre sessões. | Evitar regras duplicadas quando specs simples e `AGENTS.md` já resolvem. |
| **05. Economia de tokens** | Redução de verbosidade e custo de contexto. | Testar em *diff* real: compressão agressiva pode gerar alucinação e retrabalho. |
| **06. Design e conteúdo** | Padrão visual consistente, diagramas e assets de documentação. | Respeitar o design system do projeto para evitar visual genérico. |
| **07. Específicas de domínio** | Regras internas, nuvem ou integrações próprias do produto. | Criar apenas quando houver fluxo repetitivo real. |
