#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILLS_DEST="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"

missing=0

for src in "$REPO_ROOT"/skills/rb-*; do
  [ -d "$src" ] || continue
  name="$(basename "$src")"
  dest="$SKILLS_DEST/$name"

  if [ -e "$dest/SKILL.md" ] || [ -L "$dest" ]; then
    echo "OK: /$name"
  else
    echo "Missing: /$name"
    missing=$((missing + 1))
  fi
done

if [ "$missing" -gt 0 ]; then
  echo
  echo "Verification failed. Missing skills: $missing"
  exit 1
fi

echo
echo "All Rebo Agent Stack skills are installed."
