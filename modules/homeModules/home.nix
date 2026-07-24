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
        };
      };

      home.packages = with pkgs; [
        bat
        btop
        coreutils
        curl
        dust
        eza
        fastfetch
        fd
        fzf
        jq
        micro-with-xclip
        moreutils # sponge util
        ncdu
        nix-output-monitor
        ouch # archiving
        ripgrep
        sd
        tealdeer
        wget
      ];
    };

  flake.homeModules.defaultUser =
    { pkgs, ... }:
    {
      imports = with self.homeModules; [
        baseUser
        firefox
        helix
        kitty
        ssh
        zed
      ];

      xdg.enable = true;

      fonts.fontconfig.enable = true;

      i18n.inputMethod.fcitx5.settings.inputMethod = {
        "0".name = "keyboard-us";
        "1".name = "hangul";
      };

      services.copyq.enable = true;

      home.packages = with pkgs; [
        # CLI
        libqalculate

        # GUI
        anki
        celluloid
        devenv
        dropbox
        libreoffice-fresh
        obsidian
        pinta
        poedit
        telegram-desktop
        qbittorrent
        ungoogled-chromium
        vlc
        zoom-us

        fontconfig
      ];
    };
}
