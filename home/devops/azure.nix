{ pkgs, ... }: {
  home.packages = with pkgs; [
    # TODO: broken
    # (azure-cli.withExtensions [
    #   azure-cli.extensions.aks-preview
    #   azure-cli.extensions.ssh
    # ])
  ];
}
