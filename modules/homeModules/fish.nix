{
  flake.homeModules.fish =
    { config, pkgs, ... }:
    {
      home.packages = with pkgs; [
        bat
        eza
        fd
        sd
        wl-clipboard # copy and paste in terminal
      ];

      programs.starship = {
        enable = true;
        presets = [ "plain-text-symbols" ];
      };

      programs.zoxide = {
        enable = true;
        options = [ "--cmd j" ];
      };

      programs.fzf = {
        enable = true;
        defaultCommand = "fd --type f --strip-cwd-prefix --hidden --exclude .git";
        fileWidgetCommand = "fd --type f --strip-cwd-prefix --hidden --exclude .git";
        changeDirWidgetCommand = "fd --type f --strip-cwd-prefix --hidden --exclude .git";

        defaultOptions = [
          "--bind='ctrl-a:reload:eval $FZF_DEFAULT_COMMAND --no-ignore'" # Hot reload to include files and directories in .gitignore
        ];
      };

      programs.broot = {
        enable = true;
      };

      programs.fish = {
        enable = true;

        interactiveShellInit = ''
          set fish_greeting # Disable greeting
        '';

        shellAliases = {
          cat = "bat";
          conf = "cd ${config.home.homeDirectory}/nix-config && hx .";
          grep = "grep --color=auto";
          ll = "eza -Alh --no-quotes --git --icons=auto --group-directories-first";
          ls = "eza";
          less = "bat -p";
          tree = "eza --tree";
          cp = "cp -ivr";
          mv = "mv -iv";
          mkdir = "mkdir -pv";
        };

        shellAbbrs = {
          tempd = "cd (mktemp -d)";

          c2p = "code2prompt . --output-file code2prompt.txt --exclude=\"code2prompt.txt,*.lock,package-lock.json,*.svg\"";
          m = "micro";
          c = "wl-copy";
          p = "wl-paste";

          # nix abbreviations
          nfc = "nix flake check";
          ns = {
            setCursor = "%";
            expansion = "nix shell nixpkgs#%";
          };
          nr = {
            setCursor = "%";
            expansion = "nix run nixpkgs#%";
          };

          # git abbreviations
          g = "git";
          gcl = "git clone";
          ga = "git add -A";
          gb = "git branch";
          gco = "git checkout";
          gs = "git status -s";
          gg = "git graph";
          ginit = "git init && git add -A && git commit -m \"Initial commit\"";
          gc = {
            setCursor = "%";
            expansion = "git commit -m \"%\"";
          };
          gac = {
            setCursor = "%";
            expansion = "git add -A && git commit -m \"%\"";
          };

          template = {
            setCursor = "%";
            expansion = "nix flake init -t github:itsbilolbek/flake-templates#%";
          };
        };
      };
    };
}
