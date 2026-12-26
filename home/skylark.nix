{ config, pkgs, ... }:

{
  home.username = "skylark";
  home.homeDirectory = "/home/skylark";
  home.stateVersion = "26.05";

  fonts.fontconfig.enable = true;

  gtk = {
    enable = true;

    theme = {
      name = "adw-gtk3-dark";
      package = pkgs.adw-gtk3;
    };

    iconTheme = {
      package = pkgs.papirus-icon-theme;
      name = "Papirus-Dark";
    };
  };

  home.pointerCursor = {
    enable = true;
    package = pkgs.adwaita-icon-theme;
    name = "Adwaita";
    size = 24;
    gtk.enable = true;
    x11.enable = true;
    hyprcursor.enable = true;
  };

  xdg = {
    enable = true;

    userDirs = {
      enable = true;
      setSessionVariables = true;
      createDirectories = true;

      download = "${config.home.homeDirectory}/Downloads";
      documents = "${config.home.homeDirectory}/Documents";
      pictures = "${config.home.homeDirectory}/Pictures";
      videos = "${config.home.homeDirectory}/Videos";
      projects = "${config.home.homeDirectory}/Projects";

      desktop = null;
      music = null;
      publicShare = null;
      templates = null;
    };
  };

  xdg.configFile = {
    "fastfetch/config.jsonc".source = ../dotfiles/fastfetch/.config/fastfetch/config.jsonc;
  };

  programs.git = {
    enable = true;
    settings = {
      user.name = "Skylark";
      user.email = "152505167+SideralSkylark@users.noreply.github.com";
      core.editor = "nvim";
    };
  };

  home.packages = with pkgs; [
    vim # Text editor (fallback)
    fastfetch # System information fetcher
    btop # Resource monitor
    ripgrep # High-performance search tool
    fd # Simple and fast alternative to 'find'
    fzf # Command-line fuzzy finder
    curl # Transfer data with URLs
    wget # Retrieve files from the web
    zip # Archive utility
    unzip # Unzip utility
    p7zip # 7z compression utility
    unrar # RAR archive extractor
    man-pages # Linux manual pages
    nerd-fonts.jetbrains-mono # nerd font
    nerd-fonts.symbols-only # some symbols
    chafa # image rendering protocol
    imv # image viewer
  ];

  programs.bash = {
    enable = true;
    sessionVariables = {
      VISUAL = "nvim";
      EDITOR = "nvim";
    };
    initExtra = ''
      set -o vi
    '';
  };

  programs.starship = {
    enable = true;

    settings = {
      "$schema" = "https://starship.rs/config-schema.json";

      add_newline = true;
      command_timeout = 500;
      format = "[$directory$git_branch$git_status$cmd_duration]($style)$character";

      character = {
        success_symbol = "[❯](bold cyan)";
        error_symbol = "[❯](bold red)";
      };

      directory = {
        style = "bold cyan";
        truncation_length = 2;
        truncation_symbol = "…/";
        repo_root_style = "bold cyan";
        repo_root_format = "[$repo_root]($repo_root_style)[$path]($style)[$read_only]($read_only_style) ";
      };

      git_branch = {
        format = "[$branch]($style) ";
        style = "italic cyan";
      };

      git_status = {
        format = "[$all_status$ahead_behind]($style)";
        style = "bold cyan";
        ahead = "⇡\${count} ";
        diverged = "⇕⇡\${ahead_count}⇣\${behind_count} ";
        behind = "⇣\${count} ";
      };

      cmd_duration = {
        format = "[$duration]($style) ";
        style = "yellow";
      };
    };
  };

  programs.zoxide.enable = true;
}
