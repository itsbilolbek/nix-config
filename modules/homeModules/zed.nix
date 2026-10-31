{
  flake.homeModules.zed =
    { pkgs-unstable, ... }:
    {
      home.packages = [ pkgs-unstable.zed-editor ];

      programs.zed-editor = {
        enable = true;

        extensions = [
          "env"
          "html"
          "ini"
          "nix"
          "toml"
        ];

        userSettings = {
          auto_update = false;
          autosave = "on_focus_change";
          base_keymap = "VSCode";
          disable_ai = false;
          format_on_save = "on";
          load_direnv = "shell_hook";

          # Appearance
          buffer_line_height = "standard";
          collaboration_panel.button = false;
          colorize_brackets = true;
          cursor_blink = false;
          icon_theme = "Colored Zed Icons Theme Light";
          inlay_hints.enabled = true;
          inlay_hints.show_background = true;
          minimap.show = "never";
          preferred_line_length = 100;
          show_whitespaces = "boundary";
          soft_wrap = "bounded";
          sticky_scroll.enabled = true;
          tab_size = 2;
          theme = "Gruvbox Light";
          title_bar.show_sign_in = false;
          title_bar.show_branch_status_icon = true;
          buffer_font_family = "JetBrainsMono Nerd Font Mono";
          ui_font_family = "JetBrainsMono Nerd Font";

          indent_guides = {
            enabled = true;
          };

          tabs = {
            git_status = true;
            show_diagnostics = "errors";
            show_nav_history_buttons = false;
            show_tab_bar_buttons = false;
          };

          # Formatters and LSPs
          external_formatter = {
            command = "nix";
            arguments = [
              "fmt"
              "--"
              "--stdin"
              "{buffer_path}"
            ];
          };

          languages = {
            C.language_servers = [ "clangd" ];
            "C++".language_servers = [ "clangd" ];

            Nix.language_servers = [
              "nixd"
              "!nil"
            ];

            Python.formatter.language_server.name = "ruff";
            Python.language_servers = [
              "pyright"
              "ruff"
            ];

            CSS.language_servers = [
              "tailwindcss-intellisense-css"
              "!vscode-css-language-server"
            ];
          };

          lsp = {
            basedpyright.binary.path_lookup = true;
            clangd.binary.path_lookup = true;
            nixd.binary.path_lookup = true;
            ruff.binary.path_lookup = true;
          };
        };
      };
    };
}
