{ ... }: {
  imports = [
    # ./blender.nix # TODO: takes too long to build, using flatpak for now
    ./cascadeur.nix
    ./kodelife.nix
    ./krita.nix
    ./pureref.nix
  ];
}
