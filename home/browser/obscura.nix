{ pkgs, ... }: {
  home.packages = with pkgs; [
    obscura
  ];
}
