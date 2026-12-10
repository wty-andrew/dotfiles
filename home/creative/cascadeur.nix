{ pkgs, ... }: {
  home.packages = with pkgs; [
    cascadeur
  ];
}
