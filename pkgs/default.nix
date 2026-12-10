{ pkgs }:
{
  browseros = pkgs.callPackage ./browseros/package.nix { };
  cascadeur = pkgs.callPackage ./cascadeur/package.nix { };
  strata-desktop = pkgs.callPackage ./strata/desktop.nix { };
  strata-terminal = pkgs.callPackage ./strata/terminal.nix { };
}
