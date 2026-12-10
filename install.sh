#!/usr/bin/env bash
# Instala a skill briefing-de-agente no Claude Code (Linux / macOS).
# Uso: ./install.sh            -> instala para o seu usuário (~/.claude/skills)
#      ./install.sh --projeto  -> instala só no projeto atual (./.claude/skills)
set -euo pipefail

ORIGEM="$(cd "$(dirname "$0")" && pwd)"

if [ "${1:-}" = "--projeto" ]; then
  DESTINO="$PWD/.claude/skills/briefing-de-agente"
else
  DESTINO="$HOME/.claude/skills/briefing-de-agente"
fi

mkdir -p "$DESTINO"
# Copia só o que a skill precisa (sem .git, docs, evals)
cp "$ORIGEM/SKILL.md" "$DESTINO/"
mkdir -p "$DESTINO/references"
cp "$ORIGEM/references/"*.md "$DESTINO/references/"

echo "✅ Skill instalada em: $DESTINO"
echo "   Reabra o Claude Code para ela aparecer."
