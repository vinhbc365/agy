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

count=0
for skill_dir in "$REPO_DIR"/*/; do
  [ -f "${skill_dir}SKILL.md" ] || continue
  skill_name="$(basename "$skill_dir")"
  for target_root in "${TARGET_DIRS[@]}"; do
    mkdir -p "$target_root"
    ln -sfn "$skill_dir" "$target_root/$skill_name"
    echo "Linked: $target_root/$skill_name -> $skill_dir"
  done
  count=$((count + 1))
done

echo ""
echo "Done! Installed $count skill(s). Run 'git pull' anytime to update."
