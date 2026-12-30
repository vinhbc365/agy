#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIRS=(
  "$HOME/.gemini/config/skills"
  "$HOME/.gemini/skills"
)

# Also link into ~/.claude/skills if Claude Code is installed
if [ -d "$HOME/.claude" ]; then
  TARGET_DIRS+=("$HOME/.claude/skills")
fi

# Clean up broken symlinks that previously pointed into this repo (e.g. after renames)
for target_root in "${TARGET_DIRS[@]}"; do
  [ -d "$target_root" ] || continue
  for entry in "$target_root"/*; do
    [ -L "$entry" ] || continue
    dest="$(readlink "$entry")"
    case "$dest" in
      "$REPO_DIR"/*)
        if [ ! -e "$entry" ]; then
          rm -f "$entry"
          echo "Removed stale symlink: $entry -> $dest"
        fi
        ;;
    esac
  done
done

count=0
while IFS= read -r -d '' skill_md; do
  skill_dir="$(dirname "$skill_md")"
  skill_name="$(basename "$skill_dir")"
  for target_root in "${TARGET_DIRS[@]}"; do
    mkdir -p "$target_root"
    ln -sfn "$skill_dir" "$target_root/$skill_name"
    echo "Linked: $target_root/$skill_name -> $skill_dir"
  done
  count=$((count + 1))
done < <(find "$REPO_DIR/skills" -type f -name "SKILL.md" -print0 2>/dev/null | sort -z)

echo ""
echo "Done! Installed $count skill(s). Run 'git pull && ./install.sh' anytime to update."
