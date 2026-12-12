{...}: {
  flake.homeModules.mitos = {pkgs, ...}: let
    version = "0.3.0";
    mitos = pkgs.stdenvNoCC.mkDerivation {
      pname = "mitos";
      inherit version;
      src = pkgs.fetchurl {
        url = "https://github.com/mitos-editor/mitos/releases/download/v${version}/mitos-v${version}-aarch64-macos.tar.xz";
        hash = "sha256-/8zGOBfmX1Lg5e9+NZKt84QR/TZcYAuBZYD42SsTEak=";
      };
      sourceRoot = "mitos-v${version}-aarch64-macos";
      nativeBuildInputs = [pkgs.makeWrapper];
      dontConfigure = true;
      dontBuild = true;
      dontFixup = true;
      installPhase = ''
        runHook preInstall
        mkdir -p $out/libexec/mitos $out/bin
        cp -R ms runtime $out/libexec/mitos
        makeWrapper $out/libexec/mitos/ms $out/bin/ms
        runHook postInstall
      '';
      meta = {
        description = "Selection-first modal text editor, forked from Helix";
        homepage = "https://mitos.computer";
        license = pkgs.lib.licenses.mpl20;
        platforms = ["aarch64-darwin"];
        mainProgram = "ms";
      };
    };
  in {
    home.packages = [mitos];

    xdg.configFile."mitos/config.toml".source = ./mitos/files/config.toml;
    xdg.configFile."mitos/languages.toml".text = ''
      [[language]]
      name = "nix"
      auto-format = true
      formatter = {command = "${pkgs.alejandra}/bin/alejandra"}

      [language-server.nil]
      command = "${pkgs.nil}/bin/nil"
    '';
  };
}
