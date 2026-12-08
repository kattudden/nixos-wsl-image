{settings, ...}: {
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nixpkgs.config.allowUnfree = settings.nix.allowUnfree;
}
