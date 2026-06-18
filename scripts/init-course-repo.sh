#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TEMPLATE="$REPO_ROOT/templates/course-repo"

if [ $# -ne 1 ]; then
  echo "Usage: $0 <target-directory>" >&2
  echo "Example: $0 ~/Projects/my-agent-course-workspace" >&2
  exit 1
fi

TARGET="${1/#\~/$HOME}"

if [ ! -d "$TEMPLATE" ]; then
  echo "Template directory not found: $TEMPLATE" >&2
  exit 1
fi

mkdir -p "$TARGET"

copy_item() {
  local src="$1"
  local rel="${src#$TEMPLATE/}"
  local dest="$TARGET/$rel"

  if [ -d "$src" ]; then
    mkdir -p "$dest"
    return
  fi

  if [ -e "$dest" ]; then
    printf "File exists: %s. Overwrite? [y/N] " "$dest"
    read -r answer
    case "$answer" in
      y|Y|yes|YES)
        cp "$src" "$dest"
        echo "Updated: $dest"
        ;;
      *)
        echo "Skipped: $dest"
        ;;
    esac
  else
    mkdir -p "$(dirname "$dest")"
    cp "$src" "$dest"
    echo "Created: $dest"
  fi
}

while IFS= read -r item; do
  copy_item "$item"
done < <(find "$TEMPLATE" -mindepth 1 | sort)

echo
echo "Course workspace initialized:"
echo "  $TARGET"
echo
echo "Next steps:"
echo "1. Open this folder in Claude Code."
echo "2. Run /rb-start."
