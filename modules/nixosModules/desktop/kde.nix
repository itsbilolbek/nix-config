{ self, ... }: {
  flake.nixosModules.kde = { pkgs, ... }: {
    imports = [ self.nixosModules.desktop ];
    services = {
      desktopManager.plasma6.enable = true;
      displayManager.plasma-login-manager.enable = true;
    };

    environment.systemPackages = with pkgs; [
      kdePackages.oxygen
      kdePackages.oxygen-icons
      kdePackages.oxygen-sounds
    ];

    environment.plasma6.excludePackages = with pkgs.kdePackages; [
      discover
      khelpcenter
      konsole
      qrca
    ];
  };
}
