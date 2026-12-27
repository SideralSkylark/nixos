{ pkgs, ... }:
{
  targets.genericLinux.enable = true;
  programs.home-manager.enable = true;

  home.packages = with pkgs; [
    google-java-format
    lazygit
    tmux
    obsidian
  ];

  programs.java = {
    enable = true;
    package = pkgs.jdk25;
  };

  programs.gh.enable = true;

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
  };

  # Fedora owns ~/.bashrc, which sources everything in ~/.bashrc.d
  home.file.".bashrc.d/nix.sh".text = ''
    if [ -e "$HOME/.nix-profile/etc/profile.d/nix.sh" ]; then
      . "$HOME/.nix-profile/etc/profile.d/nix.sh"
    fi

    if [ -e "$HOME/.nix-profile/etc/profile.d/hm-session-vars.sh" ]; then
      . "$HOME/.nix-profile/etc/profile.d/hm-session-vars.sh"
    fi

    if [[ $- == *i* ]]; then
      set -o vi
      bind -m vi-insert 'Control-l: clear-screen'
      eval "$(starship init bash)"
      eval "$(direnv hook bash)"
      eval "$(zoxide init bash)"

      alias impactor="flatpak run dev.khcrysalis.PlumeImpactor"
    fi
  '';

  # GTK apps from Fedora look for themes here
  xdg.dataFile."themes/adw-gtk3-dark".source = "${pkgs.adw-gtk3}/share/themes/adw-gtk3-dark";
  xdg.dataFile."icons/Papirus".source = "${pkgs.papirus-icon-theme}/share/icons/Papirus";
  xdg.dataFile."icons/Papirus-Dark".source = "${pkgs.papirus-icon-theme}/share/icons/Papirus-Dark";
}
