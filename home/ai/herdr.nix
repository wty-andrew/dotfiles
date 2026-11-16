{ inputs, config, pkgs, helpers, ... }: {
  home.packages = [
    inputs.herdr-nix.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  xdg.configFile."herdr".source = config.lib.file.mkOutOfStoreSymlink (helpers.runtimePath ../../config/herdr);
}
