#!/usr/bin/env bash
# Downloads Hairline UI's free fix skills (MIT) from hairlineui.com/skills.
# Usage: install-hairline-skills.sh [--project]   (default: ~/.claude/skills)
set -euo pipefail
DEST="$HOME/.claude/skills"
[ "${1:-}" = "--project" ] && DEST=".claude/skills"
for s in fix-mobile fix-dark-leaks fix-ui-lag fix-scroll fix-buttons kill-framer-motion fix-ai-tells fix-3g; do
  mkdir -p "$DEST/$s"
  curl -fsSL "https://hairlineui.com/skills/$s.md" -o "$DEST/$s/SKILL.md"
  curl -fsSL "https://hairlineui.com/skills/$s-check.mjs" -o "$DEST/$s/$s-check.mjs" || echo "no verifier for $s"
  echo "installed $s -> $DEST/$s"
done
