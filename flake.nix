{
  description = "Modular NixOS WSL Flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    self,
    nixpkgs,
    nixos-wsl,
    home-manager,
    ...
  } @ inputs: let
    settings = import ./config/settings.nix;
    hosts = import ./lib {inherit inputs settings;};
  in {
    nixosConfigurations = {
      wsl = hosts.mkWsl {name = "wsl";};
    };
  };
}
