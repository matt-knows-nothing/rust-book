{
  description = "book rust flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
    fenix = {
      url = "github:nix-community/fenix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, flake-utils, fenix, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        rustToolchain = with fenix.packages.${system};
          combine [
            stable.toolchain
            stable.rust-src
          ];
      in {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            rustToolchain
            llvmPackages.bintools
          ];
          shellHook = ''
            export PS1="\[\e[38;5;187m\]┌─[\u] [\w] \[\e[38;5;181m\][dev]\[\e[38;5;187m\]\n\[\e[38;5;187m\]└─λ \[\e[0m\]"
            export CARGO_HOME="$PWD/.cargo";
          '';
        };
      }
    );
}
