{ pkgs, ... }: {
  home.packages = with pkgs; [
    strata-desktop
    strata-terminal
  ];
}
