#!/usr/bin/env bash
set -euo pipefail

REQUIRED_FILES=(
  "README.md"
  "CLAUDE.md"
  "AGENTS.md"
  ".claude/skills/seguranca-e-fundamentos/SKILL.md"
  "prompts/00-auditoria-geral.md"
  "prompts/01-race-condition.md"
  "prompts/02-idempotencia.md"
  "prompts/03-nao-confie-no-cliente.md"
  "prompts/04-separacao-responsabilidades.md"
  "prompts/05-testes-integracao.md"
  "templates/AUDITORIA.md"
  "templates/ADR-0001-arquitetura-base.md"
  "templates/threat-model.md"
  "checklists/pre-deploy.md"
  "LICENSE"
)

MISSING=0
for f in "${REQUIRED_FILES[@]}"; do
  if [ ! -f "$f" ]; then
    echo "[ERRO] Arquivo ausente: $f"
    MISSING=1
  fi
done

if [ "$MISSING" -eq 0 ]; then
  echo "[OK] Estrutura do repositório validada com sucesso (${#REQUIRED_FILES[@]} arquivos verificados)."
else
  exit 1
fi
