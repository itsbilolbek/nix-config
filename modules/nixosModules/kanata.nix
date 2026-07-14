{
  flake.nixosModules.kanata = {
    boot.kernelModules = [ "uinput" ];
    hardware.uinput.enable = true;

    # 2. Add udev rules so kanata runs seamlessly without root constraints
    services.udev.extraRules = ''
      KERNEL=="uinput", MODE="0660", GROUP="uinput", OPTIONS+="static_node=uinput"
    '';

    users.groups.uinput = { };

    # 3. Main Kanata Service configuration
    services.kanata = {
      enable = true;
      keyboards = {
        katanaKeyboard = {
          # Dynamically grabs all plugged-in keyboards.
          # For a specific board, replace with: devices = [ "/dev/input/by-path/..." ];
          extraDefCfg = ''
            process-unmapped-keys yes
          '';

          config = builtins.readFile ./kanata.kbd;
        };
      };
    };
  };
}
