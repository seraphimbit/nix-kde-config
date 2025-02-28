{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-24.11";
    home-manager.url = "github:nix-community/home-manager/release-24.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs"; # Ensure Home Manager uses the same Nixpkgs version
    nvf.url = "github:notashelf/nvf";
  };

  outputs = {
    self,
    nixpkgs,
    home-manager,
    nvf,
    ...
  }: let
    lib = nixpkgs.lib;
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};
    customNeovim = nvf.lib.neovimConfiguration {
      inherit pkgs;
      modules = [./nvf-configuration.nix];
    };
  in {
    devShells.${system}.default = pkgs.mkShell {};
    packages.${system}.default = customNeovim.neovim;

    nixosConfigurations = {
      nixos = lib.nixosSystem {
        inherit system;
        modules = [
          ./configuration.nix
          {environment.systemPackages = [customNeovim.neovim];}
        ];
      };
    };

    homeConfigurations = {
      sera = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        modules = [
          ./home.nix
          {home.packages = [customNeovim.neovim];}
        ];
      };
    };
  };
}
