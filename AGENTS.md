# AGENTS.md

Nix flake for personal dotfiles. Uses **flake-parts** + **import-tree** with the
**dendritic pattern**: every file under `modules/` is auto-imported and each file
defines flake outputs instead of being a traditional NixOS/HM module.

## Layout

```
flake.nix              # inputs, systems, install apps. Keep thin.
modules/
  homeModules/         # flake.homeModules.<name>  (home-manager)
  nixosModules/        # flake.nixosModules.<name> (NixOS)
  hosts/               # flake.{nixos,darwin}Configurations + host modules
```

- `modules/**` is loaded wholesale by `import-tree`; there is no import list to
  maintain. Add a file, get an output.
- Multi-file modules use a directory with `default.nix` and are discovered by
  listing `modules/homeModules/`. Nested `*.nix` are still auto-imported, so keep
  data files (`.lua`, `.toml`, `.md`, `.json`, `.js`) out of Nix parsing: put them
  in a `files/` subdirectory or a `_`-prefixed dir (see `herdr-app/files/`,
  `lima/_vms/`).
- `darwinModules` are declared inline in the host file under `modules/hosts/`;
  there is no top-level `darwinModules` directory.

## Conventions

- File shape:
  ```nix
  {...}: {
    flake.homeModules.foo = {pkgs, ...}: { ... };
  }
  ```
- Attribute names are camelCase (`zed-editor` -> `homeModules.zed-editor`).
- Hosts wire concrete configs by listing `self.homeModules.*` / `self.nixosModules.*`.
  Read the host file to see what a host includes; do not assume.
- Adding an app/tool = new `homeModules/<name>.nix` + add to the relevant host's
  `imports`. No registry file.
- Unfree allowed; stateVersions are pinned per host.

## Hosts / targets

This file does not keep a static host list, because host names change. Discover
the real targets:

```sh
nix eval --json .#darwinConfigurations --apply builtins.attrNames  # nix-darwin
nix eval --json .#nixosConfigurations --apply builtins.attrNames   # NixOS
nix eval --json .#homeConfigurations --apply builtins.attrNames    # standalone HM
nix flake show --all-systems                                       # everything
```

- One host = one file under `modules/hosts/`. The file defines
  `flake.<kind>Configurations.<name>` and the host module that wires the system.
- The tool follows from the attribute name: `darwinConfigurations` ->
  `darwin-rebuild`, `nixosConfigurations` -> `nixos-rebuild`,
  `homeConfigurations` -> `home-manager`.
- Systems are listed in `flake.nix` (`systems`); a host pins its own
  `nixpkgs.hostPlatform` in its host file.
- The install apps are built in `flake.nix`; check there before assuming an app
  name exists.

## Validating changes (agents)

**Never** `switch`, `nixos-rebuild`, `darwin-rebuild`, or `nix run .#<host>`.
Only the owner applies changes. Agents verify by evaluating/building, not activating.

```sh
nix-instantiate --parse modules/homeModules/foo.nix   # syntax-check one file
nix flake check --no-build                            # evaluate all outputs

# pick a real host with the discovery commands above, then evaluate or build:
nix eval .#nixosConfigurations.<host>.config.system.build.toplevel.drvPath
nix eval .#homeConfigurations.<host>.activationPackage.drvPath
nix build .#darwinConfigurations.<host>.system --no-link   # build, do NOT switch
```

Cross-system (linux config on darwin) builds may need a remote builder; prefer
`nix eval` when a full build is unnecessary.

The install apps in `flake.nix` and the README bootstrap commands are
**owner-only** and must not be run by agents.

## Notes

- Repo is **jj-colocated** (`jj` for VCS, git backend).
- License/author identity lives in `modules/homeModules/git.nix`.
- `result` symlink and `.jj/`, `.git/` are not source.
