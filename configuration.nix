# Compatibility module for older references to ./configuration.nix.
# The flake uses ./systems/wsl/configuration.nix and ./nixos directly.
{...}: let
  settings = import ./config/settings.nix;
in {
  _module.args.settings = settings;

  imports = [
    ./systems/wsl/configuration.nix
    ./nixos
  ];
}
