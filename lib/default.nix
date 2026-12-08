{
  inputs,
  settings,
}: let
  inherit (inputs) home-manager nixos-wsl nixpkgs nvf;

  homeManagerModule = {
    home-manager = {
      useGlobalPkgs = true;
      useUserPackages = true;
      extraSpecialArgs = {inherit inputs settings;};
      sharedModules = [
        nvf.homeModules.default
      ];
      users.${settings.user.name} = import ../home-manager/users;
    };
  };

  mkWsl = {
    name,
    system ? settings.system,
    modules ? [],
  }:
    nixpkgs.lib.nixosSystem {
      inherit system;

      specialArgs = {inherit inputs settings;};

      modules =
        [
          nixos-wsl.nixosModules.default
          ../systems/${name}/configuration.nix
          ../nixos
          home-manager.nixosModules.home-manager
          homeManagerModule
        ]
        ++ modules;
    };
in {
  inherit mkWsl;
}
