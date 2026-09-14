#!/usr/bin/env bash
# Portable dotfiles bootstrap (non-NixOS) + NixOS hint.
set -euo pipefail
DOTFILES="${DOTFILES:-$HOME/dotfiles}"
echo "dotfiles: $DOTFILES"

if [ ! -f "$HOME/.zshenv" ] && [ -f "$DOTFILES/.zshenv.example" ]; then
  echo "copy .zshenv.example -> ~/.zshenv (fill locally)"
  cp "$DOTFILES/.zshenv.example" "$HOME/.zshenv"
fi

if command -v nixos-rebuild >/dev/null 2>&1; then
  echo "NixOS detected. Run: sudo nixos-rebuild switch --flake $DOTFILES#nixos"
  exit 0
fi

mkdir -p "$HOME/.config"
link() { src="$1"; dst="$2"; mkdir -p "$(dirname "$dst")"; [ -e "$dst" ] || ln -s "$src" "$dst"; echo "link $dst -> $src"; }
link "$DOTFILES/nvim" "$HOME/.config/nvim"
link "$DOTFILES/ghostty" "$HOME/.config/ghostty"
link "$DOTFILES/starship/starship.toml" "$HOME/.config/starship.toml"
link "$DOTFILES/opencode/opencode.jsonc" "$HOME/.config/opencode/opencode.jsonc"
link "$DOTFILES/opencode/tui.json" "$HOME/.config/opencode/tui.json"
link "$DOTFILES/opencode/themes/gyf.json" "$HOME/.config/opencode/themes/gyf.json"
link "$DOTFILES/opencode/plugins/secret-scan.js" "$HOME/.config/opencode/plugins/secret-scan.js"
link "$DOTFILES/opencode/skills" "$HOME/.config/opencode/skills"
link "$DOTFILES/opencode/commands" "$HOME/.config/opencode/commands"
link "$DOTFILES/zsh/.zshrc" "$HOME/.zshrc"

# Share the opencode skill library with Claude Code (per-skill symlinks,
# so Claude-only skills can live alongside them in ~/.claude/skills).
"$DOTFILES/claude/sync-opencode-skills.sh"

echo "done. Fill ~/.zshenv locally; secrets never go in git."
