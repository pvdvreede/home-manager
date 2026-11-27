# dotfiles with Nix and Home Manager

To bootstrap, clone this repo. Host names are not listed here; discover them:

```sh
export NIX_CONFIG="extra-experimental-features = nix-command flakes"
nix eval --json .#darwinConfigurations --apply builtins.attrNames  # nix-darwin
nix eval --json .#nixosConfigurations --apply builtins.attrNames   # NixOS
nix eval --json .#homeConfigurations --apply builtins.attrNames    # standalone HM
nix flake show --all-systems                                       # everything
```

Each host is one file under `modules/hosts/`. Apply with the tool that matches
the configuration kind, using a host name from the lists above.

## Nix Darwin

```sh
nix run nix-darwin -- switch --flake .#<darwin-host>
```

## Home Manager

```sh
nix run home-manager -- switch --flake .#<hm-host>
```

## NixOS

```sh
sudo nixos-rebuild switch --flake .#<nixos-host> --option eval-cache false
```

## Install apps

`flake.nix` builds the install apps. `nix run .#default` detects the current
host; per-host apps are named after the hosts. Run `nix flake show` to list them.
