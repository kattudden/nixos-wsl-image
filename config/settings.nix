# Central configuration for this WSL image.
#
# This should be the only file a new user needs to edit before building the
# image. Keep values here generic and pass them into modules via `settings`.
let
  username = "nixos";
in {
  system = "x86_64-linux";

  hostName = "nixos-wsl";

  stateVersion = "26.11";
  homeStateVersion = "26.11";

  user = {
    name = username;
    fullName = "NixOS WSL User";
    email = "";
    homeDirectory = "/home/${username}";
    shell = "zsh";
    extraGroups = ["wheel"];
  };

  wsl = {
    defaultUser = username;
    automountRoot = "/mnt";
    generateHosts = true;
    generateResolvConf = true;
  };

  nix = {
    allowUnfree = true;
  };

  git = {
    signing = {
      enable = true;
      key = "";
    };
  };

  flakeRepository = {
    enable = true;
    url = "https://github.com/kattudden/nixos-wsl-image.git";
    path = "/home/${username}/Code/NixOS";
  };
}
