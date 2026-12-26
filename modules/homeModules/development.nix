{
  flake.homeModules.development = { pkgs-unstable, ... }: {
    home.packages = with pkgs-unstable; [
      code2prompt
      devenv
      uv
      zed-editor
    ];
  };
}
