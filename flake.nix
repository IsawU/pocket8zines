# cSpell:ignore nixpkgs pkgs
{
  description = "Development shell";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
    typst-package-check.url = "github:typst/package-check/v0.7.0";
    tytanic.url = "github:typst-community/tytanic/v0.4.1";
  };

  outputs = { self, nixpkgs, typst-package-check, tytanic }:
    let
      system = "x86_64-linux";
      pkgs = import nixpkgs { inherit system; };
    in {
      devShells.${system}.default = pkgs.mkShell {
        buildInputs = with pkgs; [
          cspell
          just
          oxipng
          tomlq
          typst
          typst-package-check.packages.${system}.default
          typstyle
          tytanic.packages.${system}.default
        ];
        shellHook = ''
          echo "cspell $(cspell --version)"
          just --version
          oxipng --version
          tq --version
          typst --version
          echo "typst-package-check $(typst-package-check version)"
          typstyle -V
          tt --version
        '';
      };
    };
}
