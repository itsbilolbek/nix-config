# Host: HP Laptop 15s-eq0xxx
# Display (AUO61ED): 1920x1080 in 16", 60 Hz [Built-in]
# CPU: AMD Ryzen 5 3500U (8) @ 2.10 GHz
# GPU: AMD Radeon Vega 8 Graphics [Integrated]
# Memory: 5.70 GiB
# Disk: 224.02 GiB

{ inputs, self, ... }:
{
  flake.nixosConfigurations.xenon = inputs.nixpkgs.lib.nixosSystem {
    modules = [ self.nixosModules.hostXenon ];
  };

  flake.nixosModules.hostXenon =
    { pkgs, ... }:
    {
      imports = with self.nixosModules; [
        core
        fhs
        gaming
        home-manager
        # kanata
        kde
        koreanIME
        plymouth
        # podman
        sops
        uzbekl10n
      ];

      boot.initrd.kernelModules = [ "amdgpu" ];
      boot.loader.systemd-boot.enable = true;
      boot.loader.efi.canTouchEfiVariables = true;

      system.stateVersion = "25.11";

      networking.hostName = "xenon";

      fonts = {
        packages = [ pkgs.pretendard ];
        fontDir.enable = true;
      };

      # Save hundreds of MBs by skipping offline manuals/docs
      documentation.enable = false;
      documentation.doc.enable = false;
      documentation.man.enable = false;

      programs.kdeconnect.enable = true;

      services.tailscale.enable = true;
      networking.firewall.checkReversePath = "loose";

      hardware.bluetooth = {
        enable = true;
        powerOnBoot = true;
        settings = {
          General = {
            Name = "Computer";
            ControllerMode = "dual";
            Enable = "Source,Sink,Media,Socket";
            Experimental = true;
            FastConnectable = true;
          };
          Policy = {
            AutoEnable = "true";
          };
          LE = {
            EnableAdvMonInterleaveScan = "true";
          };
        };
      };

      hardware.keyboard.qmk.enable = true;
    };
}
