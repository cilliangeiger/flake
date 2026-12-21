 
  ##########################
  ##### MASTER / FLAKE #####
  ##########################
  
{

  description = "NIXOS FLAKE [HOME MANAGER, ASAHI, x86_64]";

  #### INPUTS [SOURCES / ENTIRE SET OF DEPENDENCIES]
  inputs = {
    ### CHANNEL(S)
    #nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11"; ## STABLE
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable"; ## UNSTABLE
    ### HOME MANAGER
    home-manager.url = "github:nix-community/home-manager/release-26.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  #### OUTPUTS [MANIPULATION OF SET(S); YOU!]
  outputs = {
    self,
    nixpkgs,
    home-manager,
    ...
  } @ inputs: 
  let
    ### SYSTEMS
    systems = [ "aarch64-linux" "x86_64-linux" ]; ## APPLE SILICON, GENERIC X86_64
    forAllSystems = nixpkgs.lib.genAttrs systems; ## GENERATES ATTRIBUTE BY CALLING FUNCTION PASSED TO IT, WITH SYSTEM AS ARGUMENT
  in 
  {
    ### CUSTOM, ETC
    formatter = forAllSystems (system: nixpkgs.legacyPackages.${system}.alejandra); ## FILE FORMATTING: 'nix fmt'
    packages = forAllSystems (system: import ./pkgs nixpkgs.legacyPackages.${system}); ## CUSTOM PACKAGES
    overlays = import ./overlays {inherit inputs;}; ## CUSTOM STUFF EXPORTED AS OVERLAYS
    nixosModules = import ./modules/nixos; ## NIXOS MODULES (STUFF YOU'D UPSTREAM INTO NIXPKGS)
    homeManagerModules = import ./modules/home-manager; ## HOME-MANAGER MODULES (STUFF YOU'D UPSTREAM INTO HOME-MANAGER)

    ### HOSTS: 'nixos-rebuild --flake .#hostname'
    nixosConfigurations = {
      ## LILYPAD (MACBOOK)
      lilypad = nixpkgs.lib.nixosSystem {
        specialArgs = {inherit inputs;};
        modules = [
          ./hosts/lilypad/configuration.nix
        ];
      };
      ## LAGOON (DESKTOP)
      lagoon = nixpkgs.lib.nixosSystem {
        specialArgs = {inherit inputs;};
        modules = [
          ./hosts/lagoon/configuration.nix
        ];
      };
      ## LAKE (SERVER)
      lake = nixpkgs.lib.nixosSystem {
        specialArgs = {inherit inputs;};
        modules = [
          ./hosts/lake/configuration.nix
        ];
      };
    };

    ### HOMES: 'home-manager --flake .#username@hostname'
    homeConfigurations = {
      ## TARDIGRADE + LILYPAD
      "tardigrade@lilypad" = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.aarch64-linux; ## AARCH64 PACKAGES
        extraSpecialArgs = {inherit inputs;};
        modules = [
          ./homes/tardigrade.nix
        ];
      };
      ## TARDIGRADE + LAGOON
      "tardigrade@lagoon" = home-manager.lib.homeManagerConfiguration {
        pkgs = nixpkgs.legacyPackages.x86_64-linux; ## X86_64 PACKAGES
        extraSpecialArgs = {inherit inputs;};
        modules = [
          ./homes/tardigrade.nix
        ];
      };
    };
  };
}
