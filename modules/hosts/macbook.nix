{
  inputs,
  self,
  ...
}: {
  flake.darwinConfigurations.macbook = inputs.nix-darwin.lib.darwinSystem {
    modules = [
      inputs.home-manager.darwinModules.home-manager
      self.darwinModules.macbook
    ];
  };

  flake.darwinModules.wm = {...}: {
    homebrew.casks = [
      "omniwm"
    ];
    home-manager.users.pvdvreede = {
      imports = [self.homeModules.omniwm];
    };
  };

  flake.darwinModules.macbook = {pkgs, ...}: {
    system.stateVersion = 6;
    environment.shells = [pkgs.fish];
    programs.fish.enable = true;
    users.knownUsers = ["pvdvreede"];
    system.primaryUser = "pvdvreede";
    nixpkgs.hostPlatform = "aarch64-darwin";

    nix.settings.trusted-users = ["root" "pvdvreede"];
    nixpkgs.config.allowUnfree = true;

    system.defaults = {
      NSGlobalDomain = {
        AppleShowAllFiles = true;
        AppleShowAllExtensions = true;
        AppleICUForce24HourTime = true;
        "com.apple.swipescrolldirection" = false;
      };

      dock.autohide = true;
      dock.mru-spaces = false;
      dock.autohide-delay = 0.2;
      dock.wvous-tl-corner = 2; # mission control
      # other corners disabled
      dock.wvous-br-corner = 1;
      dock.wvous-bl-corner = 1;
      dock.wvous-tr-corner = 1;
      finder._FXShowPosixPathInTitle = true;
      finder.AppleShowAllExtensions = true;
      finder.AppleShowAllFiles = true;
      finder.CreateDesktop = false;
      finder.ShowPathbar = true;
      finder.ShowStatusBar = true;

      screensaver.askForPassword = true;
      screensaver.askForPasswordDelay = 60;

      WindowManager.EnableTiledWindowMargins = true;
      WindowManager.AutoHide = true;
      WindowManager.StandardHideWidgets = true;
      WindowManager.HideDesktop = true;
      WindowManager.EnableTilingOptionAccelerator = true;

      trackpad = {
        Clicking = true;
        TrackpadRightClick = true;
        TrackpadThreeFingerDrag = true;
      };

      menuExtraClock = {
        Show24Hour = true;
        ShowDate = 0;
        ShowDayOfMonth = true;
        ShowDayOfWeek = true;
      };
    };

    system.startup.chime = false;

    homebrew.enable = true;
    homebrew.onActivation.cleanup = "none";
    homebrew.onActivation.autoUpdate = true;
    homebrew.onActivation.upgrade = true;
    homebrew.casks = [
      "google-chrome"
      "tailscale-app"
      "visual-studio-code"
      "zed"
      "herdr-app"
      "t3-code"
      "wezterm@nightly"
      "ghostty"
    ];

    users.users.pvdvreede = {
      name = "pvdvreede";
      home = "/Users/pvdvreede";
      uid = 501;
      shell = pkgs.fish;
      isHidden = false;
    };

    home-manager.users.pvdvreede = {
      home.username = "pvdvreede";
      home.stateVersion = "24.11";
      home.homeDirectory = "/Users/pvdvreede";

      targets.darwin.copyApps.enableChecks = false;
      imports = [
        self.homeModules.fish
        self.homeModules.helix
        self.homeModules.mitos
        self.homeModules.git
        self.homeModules.jujutsu
        self.homeModules.lazygit
        self.homeModules.zoxide
        self.homeModules.eza
        self.homeModules.gh
        self.homeModules.ghq
        self.homeModules.wt
        self.homeModules.starship
        self.homeModules.kitty
        self.homeModules.opencode
        self.homeModules.lima
        self.homeModules.nix
        self.homeModules.devenv
        self.homeModules.direnv
        self.homeModules.vscode
        self.homeModules.zed-editor
        self.homeModules.ghostty
        self.homeModules.pi-coding-agent
        self.homeModules.wezterm
        self.homeModules.herdr-app
        self.homeModules.t3-code
        self.homeModules.delta
        self.homeModules.superfile
      ];
    };

    home-manager.useUserPackages = true;
    home-manager.backupFileExtension = "bak";
    home-manager.useGlobalPkgs = true;
  };
}
