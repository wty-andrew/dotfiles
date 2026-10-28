{ pkgs, ... }: {
  home.packages = with pkgs; [
    rustfs
    rustfs-cli
  ];
}
