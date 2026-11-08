{ pkgs }:
{
  browseros = pkgs.callPackage ./browseros/package.nix { };
}
