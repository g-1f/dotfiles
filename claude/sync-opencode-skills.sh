#!/usr/bin/env bash
# Mirror the shared skill library into ~/.claude/skills as symlinks.
#
# Source of truth: ~/dotfiles/opencode/skills (also symlinked to
# ~/.config/opencode/skills, so opencode and Claude Code read the same files).
# Editing a SKILL.md is live in both immediately; this script only adds links
# for new skills and prunes links whose source is gone.
set -euo pipefail

SRC="${OPENCODE_SKILLS:-$HOME/dotfiles/opencode/skills}"
DST="${CLAUDE_SKILLS:-$HOME/.claude/skills}"

[ -d "$SRC" ] || { echo "no skills at $SRC" >&2; exit 1; }
mkdir -p "$DST"

for dir in "$SRC"/*/; do
  [ -f "$dir/SKILL.md" ] || continue
  name="$(basename "$dir")"
  if [ -e "$DST/$name" ] && [ ! -L "$DST/$name" ]; then
    echo "skip  $name (real dir in .claude, not managed here)"
    continue
  fi
  ln -sfn "${dir%/}" "$DST/$name"
  echo "link  $name"
done

# Prune symlinks into the skill library whose target no longer exists.
for link in "$DST"/*; do
  [ -L "$link" ] || continue
  case "$(readlink "$link")" in
    "$SRC"/*) [ -e "$link" ] || { rm "$link"; echo "prune $(basename "$link")"; } ;;
  esac
done
