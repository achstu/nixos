{
  description = "Just random string";

  inputs = {
    # nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.05";

    # TODO: update to 26.11 someday...
    # Used only to pull a newer Immich (3.x); the rest of the system stays on 26.05.
    nixpkgs-immich.url = "github:NixOS/nixpkgs/nixos-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Add other inputs as needed
  };

  outputs =
    {
      nixpkgs,
      nixpkgs-immich,
      home-manager,
      agenix,
      disko,
      ...
    }:
    {
      nixosConfigurations = {

        # server (in the future, after migration to x1)
        # Dell Latitude 7480
        latitude7480 = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ./hosts/latitude7480
            home-manager.nixosModules.home-manager
            agenix.nixosModules.default
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.users.achstu = import ./home/achstu.nix;
            }
          ];
        };

        # ThinkPad X1 Carbon Gen 8, i7
        x1c8 = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ./hosts/x1c8
            disko.nixosModules.disko
            {
              nixpkgs.overlays = [
                (final: prev: {
                  immich = nixpkgs-immich.legacyPackages.${prev.stdenv.hostPlatform.system}.immich;
                })
              ];
            }
            home-manager.nixosModules.home-manager
            agenix.nixosModules.default
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.users.achstu = import ./home/achstu.nix;
            }
          ];
        };

        # Dell Inspiron 14 5xxx - headless Immich server at home.
        # Remote access only via Tailscale; no home router configuration.
        inspiron14 = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            ./hosts/inspiron14
            disko.nixosModules.disko
            {
              nixpkgs.overlays = [
                (final: prev: {
                  immich = nixpkgs-immich.legacyPackages.${prev.stdenv.hostPlatform.system}.immich;
                })
              ];
            }
          ];
        };
      };
    };
}
