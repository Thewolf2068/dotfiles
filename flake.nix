{
  description = "My Main NixOS flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

      catppuccin.url = "github:catppuccin/nix";

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake"; inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };

    firefox-addons = {
      url = "gitlab:rycee/nur-expressions?dir=pkgs/firefox-addons";
      inputs.nixpkgs.follows = "nixpkgs";
    };


    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nvf = {
      url = "github:notashelf/nvf";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixcord = {
      url = "github:4evy/nixcord";
      inputs.nixpkgs.follows = "nixpkgs";
    };


    # Decky/Steam deck
    jovian = {
      url = "github:Jovian-Experiments/Jovian-NixOS";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-craftapps = {
      url = "github:olafkfreund/nix-craftapps";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-flatpak.url = "github:gmodena/nix-flatpak/";

    cachyos.url = "github:xddxdd/nix-cachyos-kernel";
    deadlock-api-ingest.url = "github:deadlock-api/deadlock-api-ingest";
  };

  outputs = { self, nixpkgs, home-manager, catppuccin, zen-browser, spicetify-nix, nvf, nur, jovian, nix-craftapps, nix-flatpak, cachyos, deadlock-api-ingest, ... }@inputs:
    let
      mkHost = hostname:
        nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          specialArgs = { inherit inputs; };
          modules = [
            ./hosts/${hostname}/configuration.nix
            catppuccin.nixosModules.catppuccin
            home-manager.nixosModules.home-manager
            jovian.nixosModules.default
            cachyos.nixosModules.cachyos-eac
            cachyos.nixosModules.epic-eac
            deadlock-api-ingest.nixosModules.default
            {
              nixpkgs.overlays = [
                cachyos.overlays.pinned
              ];
              nixpkgs.config.allowUnfree = true;
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.extraSpecialArgs = { inherit inputs; };
              home-manager.users.malenia = {
                imports = [
                  ./hosts/${hostname}/home.nix
                  ./hosts/shared-home.nix
                  catppuccin.homeModules.catppuccin
                  inputs.spicetify-nix.homeManagerModules.default
                  inputs.nvf.homeManagerModules.default
                  inputs.nix-craftapps.homeManagerModules.default
                ];
              };
            }
          ];
        };
    in
    {
      nixosConfigurations.thinkpadofmiquella = mkHost "thinkpadofmiquella";
      nixosConfigurations.desktopofmiquella = mkHost "desktopofmiquella";
    };
}
