{ self, ... }: {
  flake.homeModules.development = { pkgs-unstable, ... }: {
    imports = with self.homeModules; [
      zed
    ];

    home.packages = with pkgs-unstable; [
      code2prompt
      devenv
      uv
    ];
  };
}
