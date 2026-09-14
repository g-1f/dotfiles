{ pkgs, ... }:
{
  home.username = "gyf";
  home.homeDirectory = "/home/gyf";
  home.stateVersion = "25.11";
  programs.home-manager.enable = true;
  # ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  # DOTFILES (symlinks to ~/.config/)
  # ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  xdg.configFile = {
    "hypr" = {
      source = ../hypr;
      recursive = true;
    };
    "waybar" = {
      source = ../waybar;
      recursive = true;
    };
    "ghostty" = {
      source = ../ghostty;
      recursive = true;
    };
    "nvim" = {
      source = ../nvim;
      recursive = true;
    };
    # opencode: file-level (leave ~/.config/opencode/node_modules unmanaged)
    "opencode/opencode.jsonc" = {
      source = ../opencode/opencode.jsonc;
    };
    "opencode/tui.json" = {
      source = ../opencode/tui.json;
    };
    "opencode/themes/gyf.json" = {
      source = ../opencode/themes/gyf.json;
    };
    "opencode/plugins/secret-scan.js" = {
      source = ../opencode/plugins/secret-scan.js;
    };
    # Shared skill library, read by both opencode and Claude Code.
    "opencode/skills" = {
      source = ../opencode/skills;
      recursive = true;
    };
    "opencode/commands" = {
      source = ../opencode/commands;
      recursive = true;
    };
    "starship.toml" = {
      source = ../starship/starship.toml;
    };
  };
  # ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  # HOME FILES
  # ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  # Fonts in ../fonts are local-only (licensed files gitignored, see fonts/README.md)
  home.file.".local/share/fonts" = {
    source = ../fonts;
    recursive = true;
  };
  home.file."Pictures/.keep".text = "";
  # Same skills for Claude Code. recursive = true links each file, so
  # Claude-only skills can be added alongside in ~/.claude/skills.
  home.file.".claude/skills" = {
    source = ../opencode/skills;
    recursive = true;
  };
  # ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  # USER PACKAGES
  # ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  home.packages = with pkgs; [
    # Terminal & Editor
    ghostty
    neovim
    
    # Dev tools
    claude-code
    nodejs
    lazygit
    ripgrep
    fd
    jq
    rsync
    curl
    
    # Python stack
    python3
    python3Packages.pip
    python3Packages.numpy
    python3Packages.pandas
    python3Packages.scipy
    python3Packages.matplotlib
    python3Packages.scikit-learn
    python3Packages.ipython
    python3Packages.jupyter
    python3Packages.yfinance
    
    # CLI utils
    starship
    fastfetch
    chafa
    btop
    fzf
    eza
    bat
    zoxide
    yazi
    tree
    nerd-font-patcher
    ttfautohint
    
    # Hyprland user tools
    waybar
    wofi
    dunst
    swww
    grim
    slurp
    swappy
    wl-clipboard
    cliphist
    playerctl
    libnotify
    
    # Apps
    brave
    wechat-uos
  ];
  # ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  # SHELL
  # ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  programs.zsh = {
    enable = true;
    autosuggestion.enable = false;
    syntaxHighlighting.enable = false;
    
    initContent = ''
      eval "$(starship init zsh)"
      eval "$(zoxide init zsh)"
    '';
    shellAliases = {
      vi = "nvim";
      vim = "nvim";
      ls = "eza --icons";
      ll = "eza -la --icons";
      cat = "bat";
      icat = "chafa";
      cd = "z";
      ".." = "cd ..";
      "..." = "cd ../..";
      fm = "yazi";
      dots = "cd $DOTFILES";
      mod-vim = "nvim ~/dotfiles/nvim/init.lua";
      mod-term = "nvim ~/dotfiles/ghostty/config";
      mod-opencode = "nvim ~/dotfiles/opencode/opencode.jsonc";
      mod-tui = "nvim ~/dotfiles/opencode/tui.json";
      mod-theme = "nvim ~/dotfiles/opencode/themes/gyf.json";
      mod-hooks = "nvim ~/dotfiles/opencode/plugins/secret-scan.js";
      mod-skills = "cd ~/dotfiles/opencode/skills && nvim";
      mod-zsh = "nvim ~/dotfiles/home/home.nix";
      mod-home = "nvim ~/dotfiles/home/home.nix";
      mod-nix = "nvim ~/dotfiles/nixos/configuration.nix";
      mod-starship = "nvim ~/dotfiles/starship/starship.toml";
      mod-wm = "nvim ~/dotfiles/hypr/hyprland.conf";
      mod-bar = "nvim ~/dotfiles/waybar/config";
      reload-wm = "hyprctl reload";
      rebuild = "sudo nixos-rebuild switch --flake ~/dotfiles#nixos";
      nix-clean = "sudo nix-collect-garbage -d";
      # Screenshots (since no Print key)
      ss = "grim -g \"$(slurp -d)\" - | wl-copy";
      ssf = "grim - | wl-copy";
      sss = "grim -g \"$(slurp)\" ~/Pictures/$(date +%Y%m%d_%H%M%S).png";
    };
    sessionVariables = {
      EDITOR = "nvim";
      TERMINAL = "ghostty";
      BROWSER = "brave";
      DOTFILES = "$HOME/dotfiles";
    };
  };
  programs.starship.enable = true;
  programs.zoxide.enable = true;
  # ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  # GIT
  # ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  programs.git = {
    enable = true;
    userName = "gyf"; # replace with your name locally if needed
    userEmail = "you@example.com"; # set real email via `git config --global user.email` locally
    extraConfig = {
      init.defaultBranch = "main";
      pull.rebase = false;
    };
  };
}
