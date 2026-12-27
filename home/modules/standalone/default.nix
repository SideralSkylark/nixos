{ pkgs, lib, ... }:
{
  targets.genericLinux.enable = true;
  home.packages = with pkgs; [
    nodejs_24
    jdk25
    google-java-format
    lazygit
    tmux
    obsidian
  ];

  programs.home-manager.enable = true;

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

      if [ -f "$HOME/.config/vite-plus/env" ]; then
        . "$HOME/.config/vite-plus/env"
      fi
    fi
  '';

  programs.gh.enable = true;

  programs.direnv = {
    enable = true;
    nix-direnv.enable = true;
    enableBashIntegration = true;
  };

  home.sessionVariables = {
    JAVA_HOME = "$HOME/Apps/android-studio/jbr";
    ANDROID_HOME = "$HOME/Android/Sdk";
    NDK_HOME = "$HOME/Android/Sdk/ndk/30.0.14904198";
  };

  home.shellAliases = {
    impactor = "flatpak run dev.khcrysalis.PlumeImpactor";
  };

  home.sessionPath = [
    "$HOME/.local/share/vite-plus/bin"
    "$HOME/.local/bin"
    "$HOME/.cargo/bin"
    "$HOME/.npm-global/bin"
    "$HOME/Apps/android-studio/jbr/bin"
    "$HOME/Android/Sdk/ndk/30.0.14904198/toolchains/llvm/prebuilt/linux-x86_64/bin"
  ];

  programs.bash.initExtra = lib.mkAfter ''
    if [ -f "$HOME/.config/vite-plus/env" ]; then
      . "$HOME/.config/vite-plus/env"
    fi
  '';
}
