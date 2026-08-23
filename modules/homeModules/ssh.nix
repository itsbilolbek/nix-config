{ inputs, self, ... }:
{
  flake.homeModules.ssh =
    { config, ... }:
    let
      githubSshKeyName = "github-ssh";
      inherit (config.home) homeDirectory;
    in
    {
      imports = [ inputs.sops-nix.homeManagerModules.sops ];

      sops = {
        age.keyFile = "${homeDirectory}/.config/sops/age/keys.txt";
        defaultSopsFile = "${self}/secrets/admin.yaml";
        secrets.${githubSshKeyName} = {
          path = "${homeDirectory}/.ssh/id_ed25519";
        };
      };

      home.file.".ssh/id_ed25519.pub".text =
        "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGEoLiI2EBrig34UzX2xY22+FK5JeYfUO5IqmyahjJSQ bilolbeknormuminov@gmail.com";

      programs.ssh = {
        enable = true;
        enableDefaultConfig = false;

        settings = {
          "*" = {
            forwardAgent = true;
            addKeysToAgent = "yes";
            identityFile = config.sops.secrets.${githubSshKeyName}.path;
          };
          "github.com" = {
            hostname = "github.com";
            user = "git";
          };
        };

        extraConfig = ''
          Include ~/.ssh/config.local
        '';
      };

      services.ssh-agent.enable = true;
    };
}
