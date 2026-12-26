{
  description = "Icekylin's NixOS Flake Configuration";

  inputs = {
    nixpkgs.url = "https://mirrors.cernet.edu.cn/nix-channels/nixos-26.11/nixexprs.tar.xz";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    elyoffice = {
      url = "github:ely-open-source/elyoffice";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      home-manager,
      ...
    }@inputs:
    {
      nixosConfigurations.icekylin-nixos = nixpkgs.lib.nixosSystem {
        # system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./hosts/desktop/configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.icekylin = {
              imports = [ ./home/default.nix ];
            };
            home-manager.extraSpecialArgs = inputs;
          }
        ];
      };
    };
}
