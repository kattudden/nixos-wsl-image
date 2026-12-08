# nixos-wsl-image

Modular NixOS WSL flake.

## Central configuration

Edit `config/settings.nix` before building the image. This file contains the values a new user is expected to change, for example:

- `hostName`
- `user.name`
- `user.fullName`
- `user.email`
- `user.shell`
- `wsl.defaultUser`
- `wsl.automountRoot`
- Nix-related defaults such as `nix.allowUnfree`

The rest of the repository should consume these values through the `settings` argument. This keeps the image reusable: clone the repo, adjust `config/settings.nix`, build.

## Structure

```text
config/settings.nix              # central variables
lib/default.nix                  # host factory, similar to the main NixOS flake
systems/wsl/configuration.nix    # host-specific WSL system config
nixos/                           # NixOS modules
home-manager/users/              # prepared Home-Manager module tree
```

## Build

This flake exposes a small wrapper around the NixOS-WSL tarball builder:

```sh
sudo nix run .#buildImage
```

The resulting tarball is written to `nixos-wsl.tar.gz` and can be imported into WSL with `wsl --import`.

If you call the raw NixOS-WSL builder directly, pass the desired output name explicitly:

```sh
sudo nix run .#nixosConfigurations.wsl.config.system.build.tarballBuilder -- nixos-wsl.tar.gz
```

## Home Manager

Home Manager is wired through the NixOS module in `lib/default.nix`:

```nix
home-manager.users.${settings.user.name} = import ../home-manager/users;
```

Add your desired Home-Manager modules below `home-manager/users/programs`, `home-manager/users/services`, or `home-manager/users/files`, then import them from the corresponding `default.nix`.
