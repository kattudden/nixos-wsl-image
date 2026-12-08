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

    nvf = {
      url = "github:notashelf/nvf";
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

    pkgs = import nixpkgs {
      system = settings.system;
    };

    wslConfiguration = hosts.mkWsl {name = "wsl";};

    buildWslImage = pkgs.writeShellApplication {
      name = "build-nixos-wsl-image";
      text = ''
        exec ${wslConfiguration.config.system.build.tarballBuilder}/bin/nixos-wsl-tarball-builder "$@" nixos-wsl.tar.gz
      '';
    };
  in {
    nixosConfigurations = {
      wsl = wslConfiguration;
    };

    packages.${settings.system}.buildImage = buildWslImage;

    apps.${settings.system} = {
      default = {
        type = "app";
        program = "${buildWslImage}/bin/build-nixos-wsl-image";
      };

      buildImage = {
        type = "app";
        program = "${buildWslImage}/bin/build-nixos-wsl-image";
      };
    };
  };
}
