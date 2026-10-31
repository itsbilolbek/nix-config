{ self, ... }:
{
  flake.homeModules.baseUser =
    {
      pkgs,
      username,
      ...
    }:
    {
      imports = with self.homeModules; [
        cli
        fish
      ];

      programs.home-manager.enable = true;

      home = {
        stateVersion = "25.11";
        inherit username;
        homeDirectory = "/home/${username}";
        sessionVariables = {
          "MANPAGER" = "bat -l man -p";
          "EDITOR" = "micro";
          "VISUAL" = "micro";
        };
      };

      home.packages = with pkgs; [
        broot
        btop
        coreutils
        curl
        dust
        jq
        micro-with-wl-clipboard
        moreutils # sponge util
        ncdu
        nix-output-monitor
        ouch # archiving
        ripgrep
        tealdeer
        wget
      ];
    };

  flake.homeModules.defaultUser =
    { pkgs, ... }:
    {
      imports = with self.homeModules; [
        baseUser
        development
        kitty
        ssh
      ];

      xdg.enable = true;

      fonts.fontconfig.enable = true;

      i18n.inputMethod.fcitx5.settings.inputMethod = {
        "0".name = "keyboard-us";
        "1".name = "hangul";
      };

      home.packages = with pkgs; [
        # CLI
        libqalculate

        # GUI
        anki
        brave
        celluloid
        dropbox
        kdePackages.lokalize
        keepassxc
        libreoffice-qt-fresh
        pinta
        poedit
        telegram-desktop
        qbittorrent
        # zoom-us

        # fonts
        fontconfig
        corefonts # Standard Microsoft fonts (Times New Roman, Arial, etc.)
        vista-fonts # Calibri, Cambria, Constantia, etc.

        # games
        prismlauncher
      ];
    };
}
