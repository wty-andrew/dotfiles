{ pkgs, helpers, ... }: {
  home.packages = with pkgs; [
    browseros
    (helpers.patchDesktopEntry browseros "browseros" "^Exec=browseros" "Exec=browseros --enable-wayland-ime")
  ];
}
