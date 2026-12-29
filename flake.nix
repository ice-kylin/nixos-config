{
  description = "Icekylin's NixOS Flake Configuration";

  inputs = {
    nixpkgs.url = "https://mirrors.cernet.edu.cn/nix-channels/nixos-26.11/nixexprs.tar.xz";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    agenix = {
      url = "github:ryantm/agenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    elyoffice = {
      url = "github:ely-open-source/elyoffice";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # windinput = {
    #   url = "github:huanfeng/WindInput/v0.136.0";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
  };

  outputs =
    {
      self,
      nixpkgs,
      agenix,
      home-manager,
      ...
    }@inputs:
    {
      nixosConfigurations.legion-nixos = nixpkgs.lib.nixosSystem {
        # system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/common/default.nix
          ./hosts/legion-nixos/default.nix

          agenix.nixosModules.default

          {
            nixpkgs.overlays = [
              (final: prev: {
                genoffice = final.callPackage ./pkgs/genoffice.nix { };
              })
            ];
          }

          home-manager.nixosModules.home-manager

          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.icekylin = {
              imports = [ ./users/icekylin/home.nix ];
            };
            home-manager.extraSpecialArgs = inputs;
          }
        ];
      };
    };
}
