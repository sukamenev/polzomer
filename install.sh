#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HOME_DIR="${HOME:-$(eval echo ~)}"

SKILL_TARGETS=(
  "$HOME_DIR/.claude/skills/polzomer"
  "$HOME_DIR/.codex/skills/polzomer"
  "$HOME_DIR/.gemini/config/skills/polzomer"
  "$HOME_DIR/.pi/agent/skills/polzomer"
  "$HOME_DIR/.config/opencode/skills/polzomer"
  "$HOME_DIR/.cursor/skills/polzomer"
  "$HOME_DIR/.kimi-code/skills/polzomer"
  "$HOME_DIR/.kiro/skills/polzomer"
)

echo "Installing polzomer skill from: $REPO_DIR"
echo

for target in "${SKILL_TARGETS[@]}"; do
  parent_agent_dir="$(dirname "$(dirname "$target")")"
  # For ~/.gemini/config/skills/polzomer or ~/.pi/agent/skills/polzomer, check top agent dir too
  if [[ "$target" == *"/.gemini/config/"* ]]; then
    parent_agent_dir="$HOME_DIR/.gemini"
  elif [[ "$target" == *"/.pi/agent/"* ]]; then
    parent_agent_dir="$HOME_DIR/.pi"
  elif [[ "$target" == *"/.config/opencode/"* ]]; then
    parent_agent_dir="$HOME_DIR/.config/opencode"
  fi

  # Install into all standard directories whose agent folder exists (or core 4 unconditionally)
  if [[ -d "$parent_agent_dir" ]] || [[ "$target" == *"/.claude/"* ]] || [[ "$target" == *"/.codex/"* ]] || [[ "$target" == *"/.gemini/"* ]] || [[ "$target" == *"/.cursor/"* ]]; then
    mkdir -p "$(dirname "$target")"
    rm -rf "$target"
    ln -s "$REPO_DIR" "$target"
    echo "  [OK] Linked skill -> $target"
  fi
done

if [[ -d "$HOME_DIR/.claude" ]]; then
  mkdir -p "$HOME_DIR/.claude/commands"
  cat > "$HOME_DIR/.claude/commands/polzomer.md" <<EOF
Read and execute the Polzomer skill at \`$REPO_DIR/SKILL.md\` for argument: \$ARGUMENTS
EOF
  echo "  [OK] Installed Claude /polzomer command -> $HOME_DIR/.claude/commands/polzomer.md"
fi

echo
echo "Done. Try: 'polzomer article.md' or 'polzomer habr article.md' in your agent."
