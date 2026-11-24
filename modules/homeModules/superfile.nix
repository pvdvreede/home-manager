{...}: {
  flake.homeModules.superfile = {
    config,
    ...
  }: {
    # no default_directory: leave it at "." so spf starts in the shell CWD
    programs.superfile = {
      enable = true;
      firstUseCheck = false;

      settings = {
        theme = "catppuccin-mocha";
        nerdfont = true;
        show_image_preview = true;
        metadata = true;
        zoxide_support = true;
        file_size_use_si = true;
        auto_check_update = false;
      };

      pinnedFolders = [
        {
          name = "Home";
          location = config.home.homeDirectory;
        }
        {
          name = "Nix Config";
          location = "${config.home.homeDirectory}/.config/home-manager";
        }
        {
          name = "GitHub";
          location = "${config.home.homeDirectory}/ghq/github.com";
        }
        {
          name = "Nix Store";
          location = "/nix/store";
        }
      ];
    };
  };
}
