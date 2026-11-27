# Portable PATH: NixOS manages this via home-manager, but Arch/containers need it
export PATH="$HOME/.local/bin:$HOME/.opencode/bin:$PATH"

eval "$(starship init zsh)"
eval "$(zoxide init zsh)"

alias vi="nvim"
alias vim="nvim"
alias ls="eza --icons"
alias ll="eza -la --icons"
alias cat="bat"
alias icat="chafa"
alias cd="z"
alias ..="cd .."
alias ...="cd ../.."

export DOTFILES="$HOME/dotfiles"
alias dots="cd $DOTFILES"

alias mod-vim="nvim ~/.config/nvim/init.lua"
alias mod-term="nvim ~/.config/ghostty/config"
alias mod-zsh="nvim ~/.zshrc"
alias mod-nix="sudo nvim /etc/nixos/configuration.nix"
alias mod-starship="nvim ~/.config/starship.toml"
alias mod-wm="nvim ~/.config/hypr/hyprland.conf"
alias mod-bar="nvim ~/.config/waybar/config"
alias reload-wm="hyprctl reload"

alias rebuild="sudo nixos-rebuild switch"
alias nix-clean="sudo nix-collect-garbage -d"
alias nix-sync="sudo cp /etc/nixos/configuration.nix dotfiles/nixos/configuration.nix"

export EDITOR="nvim"

HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.zsh_history


# Added by Antigravity CLI installer
export PATH="/home/gyf/.local/bin:$PATH"
