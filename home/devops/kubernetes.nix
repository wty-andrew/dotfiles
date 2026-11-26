{ config, pkgs, ... }: {
  home.packages = with pkgs; [
    cilium-cli
    hubble
    krew
    kubectl
    kubernetes-helm
    kind
  ];

  programs.k9s.enable = true;

  xdg.configFile =
    let
      themeFile = "catppuccin-frappe-transparent.yaml";
    in
    {
      "k9s/skins/${themeFile}".source = config.catppuccin.sources.k9s + "/${themeFile}";
    };

  home.sessionPath = [
    "${config.home.homeDirectory}/.krew/bin"
  ];
}
