_: {
  xdg = {
    # adds XDG_CACHE_HOME, XDG_CONFIG_HOME, XDG_DATA_HOME, XDG_STATE_HOME
    enable = true;

    userDirs = {
      enable = true;
      createDirectories = true;
      desktop = null;
      publicShare = null;
      templates = null;

      # this is new default for home.stateVersion 26.05
      setSessionVariables = false;
    };

    mimeApps = {
      enable = true;
      defaultApplications = {
        "application/zip" = [ "engrampa.desktop" ];
        "application/gzip" = [ "engrampa.desktop" ];
        "inode/directory" = [ "thunar.desktop" ];
      };
    };

    configFile."mimeapps.list".force = true;
  };
}
