{ config, pkgs, ... }: {
  # https://nixos.wiki/wiki/Visual_Studio_Code
  home.packages = with pkgs; [
    vscode.fhs
  ];

  # https://discourse.nixos.org/t/how-to-install-latest-vscode-insiders/7895
  programs.vscode = {
    enable = true;

    package = (pkgs.vscode.override { isInsiders = true; }).overrideAttrs (oldAttrs: {
      src = builtins.fetchTarball {
        # redirected url from: https://update.code.visualstudio.com/latest/linux-x64/insider
        url = "https://vscode.download.prss.microsoft.com/dbazure/download/insider/0c612946931942497360d5b93f469aad99dcc113/code-insider-x64-1796405668.tar.gz";
        sha256 = "1siayhv8ygvhpr00jgw26n44sv3vrzifjzhmbxdm7q4i44irgaz6";
      };
      version = "latest";
    });
  };

  home.sessionPath = [
    "${config.xdg.configHome}/Code/User/globalStorage/ms-vscode-remote.remote-containers/cli-bin"
  ];
}
