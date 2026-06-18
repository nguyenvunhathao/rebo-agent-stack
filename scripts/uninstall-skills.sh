#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SKILLS_DEST="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"

if [ ! -d "$SKILLS_DEST" ]; then
  echo "Claude skills directory does not exist: $SKILLS_DEST"
  exit 0
fi

removed=0
skipped=0

for dest in "$SKILLS_DEST"/rb-*; do
  [ -e "$dest" ] || [ -L "$dest" ] || continue
  name="$(basename "$dest")"

  if [ -L "$dest" ]; then
    target="$(readlink "$dest")"
    case "$target" in
      "$REPO_ROOT"/skills/rb-*)
        rm "$dest"
        echo "Removed: /$name"
        removed=$((removed + 1))
        ;;
      *)
        echo "Skipped non-Rebo symlink: $dest -> $target"
        skipped=$((skipped + 1))
        ;;
    esac
  elif [ -f "$dest/SKILL.md" ] && grep -q "Rebo" "$dest/SKILL.md"; then
    printf "Remove installed Rebo skill folder /%s? [y/N] " "$name"
    read -r answer
    case "$answer" in
      y|Y|yes|YES)
        rm -rf "$dest"
        echo "Removed: /$name"
        removed=$((removed + 1))
        ;;
      *)
        echo "Skipped: /$name"
        skipped=$((skipped + 1))
        ;;
    esac
  else
    echo "Skipped non-Rebo skill: $dest"
    skipped=$((skipped + 1))
  fi
done

echo
echo "Uninstall complete."
echo "Removed: $removed"
echo "Skipped: $skipped"
