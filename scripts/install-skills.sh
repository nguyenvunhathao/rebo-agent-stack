#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILLS_SRC="$REPO_ROOT/skills"
SKILLS_DEST="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"

if [ ! -d "$SKILLS_SRC" ]; then
  echo "Could not find skills directory: $SKILLS_SRC" >&2
  exit 1
fi

mkdir -p "$SKILLS_DEST"

echo "Installing Rebo Agent Stack skills into:"
echo "  $SKILLS_DEST"
echo

installed=0
skipped=0

for src in "$SKILLS_SRC"/rb-*; do
  [ -d "$src" ] || continue
  name="$(basename "$src")"
  dest="$SKILLS_DEST/$name"

  if [ -e "$dest" ] || [ -L "$dest" ]; then
    if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
      echo "Already installed: /$name"
      installed=$((installed + 1))
      continue
    fi

    echo "A skill already exists at: $dest"
    printf "Replace it with Rebo skill /%s? [y/N] " "$name"
    read -r answer
    case "$answer" in
      y|Y|yes|YES)
        backup="$dest.backup.$(date +%Y%m%d%H%M%S)"
        mv "$dest" "$backup"
        echo "Backed up existing skill to: $backup"
        ;;
      *)
        echo "Skipped: /$name"
        skipped=$((skipped + 1))
        continue
        ;;
    esac
  fi

  ln -s "$src" "$dest"
  echo "Installed: /$name"
  installed=$((installed + 1))
done

echo
echo "Rebo Agent Stack installed."
echo "Installed: $installed"
echo "Skipped: $skipped"
echo
echo "Next steps:"
echo "1. Open a student course workspace in Claude Code."
echo "2. Run /rb-start."
echo "3. Use /rb-save-progress after each session."
echo
echo "Optional Claude instruction:"
echo "Use Rebo Agent Stack commands with the /rb-* prefix for the AI Agent / Vibe Code course."
