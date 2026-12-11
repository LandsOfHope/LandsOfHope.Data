{
  description = "LandsOfHope.Data: the game's static data, JSON schemas and generated TypeScript API";
  inputs = {
    blueprint = {
      inputs = {
        nixpkgs.follows = "nixpkgs";
        systems.follows = "systems";
      };
      url = "github:numtide/blueprint";
    };
    bun2nix = {
      inputs = {
        flake-parts.follows = "flake-parts";
        nixpkgs.follows = "nixpkgs";
        systems.follows = "systems";
        treefmt-nix.follows = "treefmt-nix";
      };
      url = "github:nix-community/bun2nix";
    };
    flake-compat.url = "github:NixOS/flake-compat";
    flake-parts = {
      inputs.nixpkgs-lib.follows = "nixpkgs-lib";
      url = "github:hercules-ci/flake-parts";
    };
    flake-utils = {
      inputs.systems.follows = "systems";
      url = "github:numtide/flake-utils";
    };
    git-hooks = {
      inputs = {
        flake-compat.follows = "flake-compat";
        nixpkgs.follows = "nixpkgs";
      };
      url = "github:cachix/git-hooks.nix";
    };
    git-hooks-nix = {
      inputs = {
        flake-compat.follows = "flake-compat";
        nixpkgs.follows = "nixpkgs";
      };
      url = "github:cachix/git-hooks.nix";
    };
    nixpkgs.url = "github:synackdoche/nixpkgs/nixos-26.05";
    nixpkgs-lib.url = "github:nix-community/nixpkgs.lib";
    pedantix = {
      inputs = {
        flake-parts.follows = "flake-parts";
        git-hooks-nix.follows = "git-hooks-nix";
        nixpkgs.follows = "nixpkgs";
        treefmt-nix.follows = "treefmt-nix";
      };
      url = "github:swarsel/pedantix";
    };
    synackdoche-caddy = {
      inputs = {
        nixpkgs.follows = "nixpkgs";
        synackdoche-flake.follows = "synackdoche-flake";
        systems.follows = "systems";
      };
      url = "git+ssh://git@github.com/synackdoche/caddy.git";
    };
    synackdoche-flake = {
      inputs = {
        blueprint = {
          follows = "blueprint";
          inputs.systems.follows = "systems";
        };
        flake-compat.follows = "flake-compat";
        git-hooks.follows = "git-hooks";
        nixpkgs.follows = "nixpkgs";
        pedantix = {
          follows = "pedantix";
          inputs = {
            flake-parts.follows = "flake-parts";
            git-hooks-nix.follows = "git-hooks-nix";
          };
        };
        systems.follows = "systems";
        treefmt-nix.follows = "treefmt-nix";
      };
      url = "github:synackdoche/flake";
    };
    systems.url = "github:nix-systems/triplet";
    treefmt-nix = {
      inputs.nixpkgs.follows = "nixpkgs";
      url = "github:numtide/treefmt-nix";
    };
  };
  outputs =
    inputs:
    inputs.synackdoche-flake {
      inherit inputs;
      nixpkgs.overlays = [ inputs.bun2nix.overlays.default ];
      referencedDocs.character-actions = {
        description = "How the character action data is laid out.";
        path = "characters/actions/README.md";
      };
      systems = [ "x86_64-linux" ];
    };
}
