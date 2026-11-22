{
  description = "Flakey McFlakeface";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.05";
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    helium = {
      url = "github:AlvaroParker/helium-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia.url = "github:noctalia-dev/noctalia-shell";
    tar1090 = {
      url = "github:ryan-pratt/tar1090-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    xremap-flake.url = "github:xremap/nix-flake";
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
  };

  outputs = inputs@{ self, nixpkgs, home-manager, ... }: {
    nixosConfigurations = {
      microburst = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/microburst
          home-manager.nixosModules.home-manager
          {
            home-manager = {
              backupFileExtension = "bak";
              useGlobalPkgs = true;
              useUserPackages = true;
              users.marten = {
                imports = [ ./home/base.nix ];
                home.stateVersion = "26.05";
              };
              extraSpecialArgs = {
                inherit inputs;
              };
            };
          }
        ];
      };

      inversion = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/inversion
          inputs.xremap-flake.nixosModules.default
          home-manager.nixosModules.home-manager
          {
            services.xremap = {
              enable = true;
              config.modmap = [
                {
                  name = "Better ctrl";
                  remap = { "CapsLock" = "Ctrl_L"; };
                }
              ];
            };
            home-manager = {
              backupFileExtension = "bak";
              useGlobalPkgs = true;
              useUserPackages = true;
              users.marten = {
                imports = [ ./home/base.nix ];
                home.stateVersion = "26.05";
              };
              extraSpecialArgs = {
                inherit inputs;
              };
            };
          }
        ];
      };

      mesocyclone = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/mesocyclone
          inputs.disko.nixosModules.disko
          inputs.tar1090.nixosModules.default
          home-manager.nixosModules.home-manager
          {
            home-manager = {
              backupFileExtension = "bak";
              useGlobalPkgs = true;
              useUserPackages = true;
              users.marten = {
                imports = [ ./home/base.nix ];
                home.stateVersion = "26.05";
              };
              extraSpecialArgs = {
                inherit inputs;
              };
            };
          }
        ];
      };
    };
  };
}
