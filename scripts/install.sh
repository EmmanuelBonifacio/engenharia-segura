#!/usr/bin/env bash
set -euo pipefail

TARGET="${1:-.}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

echo "Instalando engenharia-segura-repo em: $TARGET"
mkdir -p "$TARGET/.claude/skills" "$TARGET/prompts" "$TARGET/templates" "$TARGET/checklists"

cp -r "$REPO_ROOT/.claude/skills/seguranca-e-fundamentos" "$TARGET/.claude/skills/"
cp "$REPO_ROOT/CLAUDE.md" "$TARGET/CLAUDE.md"
cp "$REPO_ROOT/AGENTS.md" "$TARGET/AGENTS.md"
cp -r "$REPO_ROOT/prompts/." "$TARGET/prompts/"
cp -r "$REPO_ROOT/templates/." "$TARGET/templates/"
cp -r "$REPO_ROOT/checklists/." "$TARGET/checklists/"

echo "Concluido! Claude Code e agentes compatíveis com AGENTS.md já podem usar a skill."
