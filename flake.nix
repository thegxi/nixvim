{
  description = "my-nixvim — 个人 Neovim 配置（基于 NixVim 与 CookNixvim 改造）";
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    nixvim.url = "github:nix-community/nixvim";
    flake-parts.url = "github:hercules-ci/flake-parts";
  };
  outputs = {
    nixvim,
    flake-parts,
    ...
  } @ inputs:
    flake-parts.lib.mkFlake {inherit inputs;} {
      systems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      perSystem = {
        system,
        pkgs,
        lib,
        self,
        ...
      }: let
        nixvimLib = nixvim.lib.${system};
        nixvim' = nixvim.legacyPackages.${system};
        nixvimModule = {
          module = import ./config;
          extraSpecialArgs = {
            # inherit (inputs) foo;
          };
        };
        nvim = nixvim'.makeNixvimWithModule nixvimModule;
      in {
        checks = {
          # Run `nix flake check .` to verify that your config is not broken
          default = nixvimLib.check.mkTestDerivationFromNixvimModule nixvimModule;
        };

        packages = {
          # Lets you run `nix run .` to start nixvim
          my-nixvim = nvim;
          default = nvim;
        };
        apps.default = {
          type = "app";
          program = "${nvim}/bin/nvim";
        };

        devShells.default = pkgs.mkShell {
          packages = [
            # nvim
          ];
        };
      };

      # 导出模块，方便在自己的 NixOS / home-manager 配置中直接引用：
      #   modules = [ inputs.my-nixvim.nixosModules.default ];
      # 或
      #   home-manager.users.xxx.imports = [ inputs.my-nixvim.homeManagerModules.default ];
      flake = {
        nixosModules.default = {
          imports = [nixvim.nixosModules.default];
          programs.nixvim = {
            enable = true;
            imports = [./config];
          };
        };
        homeManagerModules.default = {
          imports = [nixvim.homeManagerModules.default];
          programs.nixvim = {
            enable = true;
            imports = [./config];
          };
        };
      };
    };
}
