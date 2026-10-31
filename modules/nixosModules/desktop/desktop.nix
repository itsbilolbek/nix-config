{
  flake.nixosModules.desktop =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        brightnessctl
        wireplumber
        bluez
        bluez-tools
      ];

      services = {
        printing.enable = true;
        pulseaudio.enable = false;

        pipewire = {
          enable = true;
          alsa.enable = true;
          alsa.support32Bit = true;
          pulse.enable = true;

          wireplumber.enable = true;
          wireplumber.package = pkgs.wireplumber;
        };

        libinput = {
          enable = true;
          touchpad.naturalScrolling = true;
          mouse = {
            # Disable mouse acceleration
            accelProfile = "flat";
            accelSpeed = "0";
          };
        };
      };

      security.rtkit.enable = true;
    };
}
