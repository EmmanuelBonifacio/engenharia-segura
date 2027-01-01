# Engenharia Segura — Framework de Auditoria, Fundamentos e Fluxo Multi-Agente

Repositório profissional e modular criado para padronizar **auditorias de segurança**, **fundamentos de engenharia de software**, **prompts de execução segura**, **templates arquiteturais** e **automação de workspaces com Git Worktrees** em projetos desenvolvidos com agentes de IA (**Claude Code**, **Gemini** e **Codex**).

## Estrutura do Repositório

```text
engenharia-segura-repo-v2/
├── .github/
│   ├── workflows/
│   │   └── validate.yml              # CI que valida estrutura e arquivos do repo
│   └── PULL_REQUEST_TEMPLATE.md      # Checklist obrigatório ao abrir PR
├── .claude/
│   └── skills/
│       └── seguranca-e-fundamentos/
│           ├── SKILL.md              # Skill pronta para o Claude Code
│           └── references/
│               ├── fundamentos.md    # Os 5 fundamentos e ordem de execução
│               ├── mapa-skills.md    # Catálogo de categorias de skills
│               └── fluxo-multi-agente.md # Worktrees, paralelismo e validação
├── prompts/
│   ├── 00-auditoria-geral.md         # Auditoria somente-leitura (gera AUDITORIA.md)
│   ├── 01-race-condition.md          # Condições de corrida resolvidas no banco
│   ├── 02-idempotencia.md            # Webhooks, chaves únicas e Idempotency-Key
│   ├── 03-nao-confie-no-cliente.md   # Regras no servidor, segredos e RLS
│   ├── 04-separacao-responsabilidades.md # Refatoração segura em camadas simples
│   └── 05-testes-integracao.md       # Request specs em describe/it com banco real
├── templates/
│   ├── AUDITORIA.md                  # Modelo do relatório de auditoria
│   ├── ADR-0001-arquitetura-base.md  # Decisão arquitetural (multi-tenant)
│   └── threat-model.md               # Modelo de ameaças (IDOR, segredos, corrida)
├── checklists/
│   └── pre-deploy.md                 # Validação final antes de subir pra produção
├── scripts/
│   ├── install.sh                    # Instalador automático (Linux / macOS)
│   ├── install.ps1                   # Instalador automático (Windows / PowerShell)
│   └── validate-repo.sh              # Validador de integridade do repositório
├── CLAUDE.md                         # Instruções automáticas lidas pelo Claude Code
├── AGENTS.md                         # Ponte multi-agente (Gemini, Codex, Cursor)
├── package.json                      # Scripts de validação local (npm run validate)
├── Makefile                          # Atalhos úteis (make install, make validate)
├── CONTRIBUTING.md                   # Regras de contribuição e uso em branch
├── CHANGELOG.md                      # Histórico de versões
├── LICENSE                           # Licença MIT
├── .gitignore                        # Ignora .env, node_modules, relatórios locais
└── README.md                         # Documentação principal
```

## Instalação Rápida

### Linux / macOS
```bash
./scripts/install.sh /caminho/do/seu-projeto
```

### Windows (PowerShell)
```powershell
./scripts/install.ps1 -TargetPath "C:\caminho\do\seu-projeto"
```

## Ordem Recomendada de Execução

Sempre trabalhe em uma **branch ou Git Worktree separada**, leia o relatório antes de aceitar alterações e nunca rode testes contra o banco de produção:

1. **Auditoria inicial (somente leitura):** rode `prompts/00-auditoria-geral.md` para gerar `AUDITORIA.md`.
2. **Testes de integração (`prompts/05-testes-integracao.md`):** trave o comportamento atual antes de mexer em qualquer código.
3. **Nunca confie no cliente (`prompts/03-nao-confie-no-cliente.md`):** feche a porta aberta (regras no servidor, segredos e RLS).
4. **Race condition (`prompts/01-race-condition.md`) e Idempotência (`prompts/02-idempotencia.md`):** proteja dinheiro, estoque, quotas e webhooks.
5. **Separação de responsabilidades (`prompts/04-separacao-responsabilidades.md`):** refatore por último, com os testes já protegendo o comportamento.
6. **Validação pré-deploy (`checklists/pre-deploy.md`):** revise *diff*, performance/LCP, *smoke test* em *beta* e abra PR.

## Como Usar com Agentes

- **Claude Code:** o arquivo `CLAUDE.md` e a pasta `.claude/skills/seguranca-e-fundamentos/` são carregados automaticamente ao abrir o projeto.
- **Gemini / Codex / Cursor:** aponte as regras da extensão ou sessão para o arquivo `AGENTS.md` na raiz do projeto.

## Licença

MIT — consulte o arquivo `LICENSE`.
