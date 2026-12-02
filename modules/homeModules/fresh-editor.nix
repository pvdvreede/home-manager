{...}: {
  flake.homeModules.fresh-editor = {pkgs, ...}: {
    programs.fresh-editor = {
      enable = true;
      defaultEditor = false;
      mutableSettings = true;
      settings = {
        theme = "tokyo-night";
        editor = {
          tab_size = 2;
          relative_line_numbers = true;
          trim_trailing_whitespace_on_save = true;
          ensure_final_newline_on_save = true;
          auto_read_only = true;
          show_menu_bar = false;
        };
        file_explorer.side = "right";
        plugins.orchestrator.settings = {
          autoOpenDock = "always";
          defaultView = "card";
          claudeCloud = false;
        };
        languages.nix = {
          format_on_save = true;
          formatter = {
            command = "${pkgs.alejandra}/bin/alejandra";
            args = ["--quiet" "-"];
            stdin = true;
          };
        };
        lsp.nix = [
          {
            command = "${pkgs.nil}/bin/nil";
            enabled = true;
            auto_start = true;
          }
        ];
      };
    };
  };
}
