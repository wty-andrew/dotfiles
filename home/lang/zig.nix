{ config, pkgs, helpers, ... }: {
  home.packages = with pkgs; [
    zig
    zls
  ];

  xdg.configFile."zls.json".source = config.lib.file.mkOutOfStoreSymlink (helpers.runtimePath ../../config/zig/zls.json);
}
