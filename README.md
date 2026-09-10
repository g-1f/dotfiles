# dotfiles (public)

Single public repo — no secrets. Machine-specific values are templates.

## Layout

- `zsh/.zshrc` — portable shell, aliases
- `.zshenv.example` — copy to `~/.zshenv`, fill keys locally (real file gitignored)
- `starship/starship.toml`, `ghostty/config`, `hypr/`, `waybar/`, `nvim/`
- `opencode/{opencode.jsonc,tui.json,themes/gyf.json,plugins/secret-scan.js}`
- `windows-terminal/gyf.json` — Windows Terminal color scheme (same `gyf` palette)
- `macos/{gyf.keylayout,my_theme.itermcolors}` — macOS keyboard + iTerm theme
- `home/home.nix`, `nixos/configuration.nix`, `flake.nix` — NixOS + home-manager
- `nixos/hardware-configuration.nix.example` — real file gitignored, regenerate via `nixos-generate-config`
- `fonts/README.md` — licensed fonts stay local, not in git
- `brave/` — bookmarks stay local, not in git

## Theme `gyf`

Same palette everywhere: `ghostty`, `nvim/init.lua`, `opencode/themes/gyf.json`,
`macos/my_theme.itermcolors`, `windows-terminal/gyf.json`.

Import on Windows: Settings → Color schemes → Add new → paste `windows-terminal/gyf.json`.

## Setup

```sh
git clone <your-public-url> ~/dotfiles
cp ~/dotfiles/.zshenv.example ~/.zshenv   # fill keys locally
# NixOS:
sudo nixos-generate-config  # creates real hardware-configuration.nix (gitignored)
sudo nixos-rebuild switch --flake ~/dotfiles#nixos
# Portable (non-NixOS): symlink zsh/starship/nvim/ghostty as needed, see install.sh
```

## Secrets policy

- Never commit `*_API_KEY`, `*_PASSWORD`, `*_SECRET`, connection strings, `~/.ssh/*`, histories, `brave/bookmarks*`, `*.otf`.
- Local only: `~/.zshenv`, `~/.zshenv.local`, `~/.env`, `nixos/hardware-configuration.nix`.
- `opencode/plugins/secret-scan.js` blocks risky `write`/`edit` calls.
- History note: old commits once contained secrets — this cleaned tree must go out as fresh history (orphan branch / new repo) + rotate all previously tracked keys.
