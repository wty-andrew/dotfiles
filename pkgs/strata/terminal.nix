# strata terminal taken from the copy bundled in the desktop AppImage
{
  lib,
  buildFHSEnv,
  callPackage,
}:

let
  inherit (callPackage ./appimage.nix { }) version contents;
in
buildFHSEnv {
  inherit version;
  pname = "strata";

  targetPkgs = pkgs: [
    pkgs.zlib
    pkgs.libxcrypt-legacy # libcrypt.so.1 for the bundled python
    pkgs.stdenv.cc.cc.lib # libstdc++ / libgcc_s
  ];

  runScript = "${contents}/usr/lib/Strata/control/bin/strata";

  profile = ''
    export PYTHONDONTWRITEBYTECODE=1
    export STRATA_NO_HANDOVER=1
    export STRATA_UPDATE_CHECK=0
  '';

  meta = {
    description = "The terminal app for Strata";
    homepage = "https://github.com/Niko1221/Strata";
    license = lib.licenses.mit;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
    mainProgram = "strata";
  };
}
