{
  lib,
  appimageTools,
  callPackage,
}:

let
  inherit (callPackage ./appimage.nix { }) version contents;
in
appimageTools.wrapAppImage {
  inherit version;
  pname = "strata-desktop";
  src = contents;

  extraPkgs = pkgs: [
    pkgs.libgpg-error # needed by the bundled libgcrypt
  ];

  # host GIO modules might built against a newer glib than the bundled one and fail to load
  profile = ''
    unset GIO_EXTRA_MODULES
  '';

  extraInstallCommands = ''
    install -Dm444 ${contents}/usr/share/applications/Strata.desktop \
      $out/share/applications/strata-desktop.desktop

    cp -r ${contents}/usr/share/icons $out/share/
  '';

  meta = {
    description = "Qwen3.8-Flash-Next on any consumer hardware";
    homepage = "https://github.com/Niko1221/Strata";
    license = lib.licenses.mit;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
    mainProgram = "strata-desktop";
  };
}
