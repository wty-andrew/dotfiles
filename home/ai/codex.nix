{ config, pkgs, helpers, ... }: {
  home.packages = with pkgs; [
    llm-agents.codex
  ];

  programs.codexDesktopLinux = {
    enable = true;
  };

  home.file.".codex".source = config.lib.file.mkOutOfStoreSymlink (helpers.runtimePath ../../config/codex);
}
