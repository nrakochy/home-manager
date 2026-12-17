{
  description = "ftw";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { nixpkgs, home-manager, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let pkgs = nixpkgs.legacyPackages.${system}; in
      {
        packages.homeConfigurations = {
          workMac = home-manager.lib.homeManagerConfiguration {
            inherit pkgs;

            modules = [
              ./home.nix
              ./packages/mac.nix
              ./packages/common.nix
              ./packages/nvim.nix
              ./packages/tmux.nix
              ./packages/zsh.nix
              ./packages/starship.nix
            ];

            extraSpecialArgs = {
              username = "nrakochy";
              homeDirectory = "/Users/nrakochy";
              outputName = "workMac";
            };
          };

          oxide = home-manager.lib.homeManagerConfiguration {
            inherit pkgs;

            modules = [
              ./home.nix
              ./packages/common.nix
              ./packages/linux.nix
              ./packages/nvim.nix
              ./packages/tmux.nix
              ./packages/zsh.nix
              ./packages/starship.nix
            ];

            extraSpecialArgs = {
              username = "ubuntu";
              homeDirectory = "/home/ubuntu";
              outputName = "oxide";
            };
          };
        };
      });
}
