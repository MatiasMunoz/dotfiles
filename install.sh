#!/usr/bin/env bash
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing dotfiles from $DOTFILES_DIR..."

# Claude Code skills
CLAUDE_SKILLS_SRC="$DOTFILES_DIR/claude/skills"
CLAUDE_SKILLS_DST="$HOME/.claude/skills"

if [ -L "$CLAUDE_SKILLS_DST" ]; then
  echo "  ~/.claude/skills already symlinked, skipping"
elif [ -d "$CLAUDE_SKILLS_DST" ]; then
  echo "  Backing up existing ~/.claude/skills → ~/.claude/skills.bak"
  mv "$CLAUDE_SKILLS_DST" "${CLAUDE_SKILLS_DST}.bak"
  ln -sf "$CLAUDE_SKILLS_SRC" "$CLAUDE_SKILLS_DST"
  echo "  Symlinked ~/.claude/skills → $CLAUDE_SKILLS_SRC"
else
  mkdir -p "$HOME/.claude"
  ln -sf "$CLAUDE_SKILLS_SRC" "$CLAUDE_SKILLS_DST"
  echo "  Symlinked ~/.claude/skills → $CLAUDE_SKILLS_SRC"
fi

echo "Done."
