{ config, lib, pkgs, ... }:
with
lib;
{

  config = mkIf (config.elemental.role == "nixos-workstation") {
    elemental.home.program = {
      editor.vscode.enable = true;
      editor.neovim.enable = true;
    };

    # Environment
    home.sessionVariables = {
      EDITOR = "code --wait";
      JAVA_HOME = "${pkgs.jdk}/lib/openjdk";
    };

    home.packages = with pkgs; [
      spotify
      slack
      vlc
      fastfetch
      chromium
      firefox-devedition
      jdk
      stable.vagrant
      stable.jetbrains.idea-community
      discord
      localsend
      vscode
      wl-clipboard
      gnomeExtensions.tailscale-qs
      zoom-us
      (logseq.override { nodejs-slim = nodejs-slim_24; })
      regctl
    ];

    services.gpg-agent.pinentry.package = pkgs.pinentry-curses;

    dconf.settings."org/gnome/desktop/wm/preferences".button-layout = ":minimize,maximize,close";

    gtk = {
      enable = true;
      theme = {
        name = "adw-gtk3-dark";
        package = pkgs.adw-gtk3;
      };
      iconTheme = {
        name = "Tela";
        package = pkgs.tela-icon-theme;
      };
    };
  };
}
