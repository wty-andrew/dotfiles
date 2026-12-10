{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
  makeWrapper,
  copyDesktopItems,
  makeDesktopItem,
  xkeyboard_config,
  vulkan-loader,
  blas,
  bzip2,
  freetype,
  lapack,
  libffi,
  libfontenc,
  libglvnd,
  libice,
  libpulseaudio,
  libsm,
  libuuid,
  libx11,
  libxau,
  libxaw,
  libxcb,
  libxcb-cursor,
  libxcb-image,
  libxcb-keysyms,
  libxcb-render-util,
  libxcb-util,
  libxcb-wm,
  libxcomposite,
  libxcursor,
  libxdamage,
  libxdmcp,
  libxext,
  libxfixes,
  libxi,
  libxinerama,
  libxkbfile,
  libxmu,
  libxpm,
  libxrandr,
  libxrender,
  libxscrnsaver,
  libxt,
  libxtst,
  libxv,
  libxxf86vm,
  ncurses,
  sqlite,
  wayland,
  xz,
  zlib,
}:

let
  pname = "cascadeur";
  version = "2026.3.1";
in
stdenv.mkDerivation {
  inherit pname version;

  src = fetchurl {
    url = "https://cascadeur.com/storage/builds/${version}/linux";
    name = "cascadeur-linux.tgz";
    hash = "sha256-qslhdvrUQIgjSKIxd8x2TEvElGHV/O7KanePGH+zux8=";
  };

  sourceRoot = "cascadeur-linux";

  dontConfigure = true;
  dontBuild = true;
  dontStrip = true;
  # patchelf --shrink-rpath would drop the $ORIGIN entries the bundled libraries rely on
  dontPatchELF = true;
  strictDeps = true;

  nativeBuildInputs = [
    autoPatchelfHook
    makeWrapper
    copyDesktopItems
  ];

  buildInputs = [
    blas
    bzip2
    freetype
    lapack
    libffi
    libfontenc
    libglvnd
    libice
    libpulseaudio
    libsm
    libuuid
    libx11
    libxau
    libxaw
    libxcb
    libxcb-cursor
    libxcb-image
    libxcb-keysyms
    libxcb-render-util
    libxcb-util
    libxcb-wm
    libxcomposite
    libxcursor
    libxdamage
    libxdmcp
    libxext
    libxfixes
    libxi
    libxinerama
    libxkbfile
    libxmu
    libxpm
    libxrandr
    libxrender
    libxscrnsaver
    libxt
    libxtst
    libxv
    libxxf86vm
    ncurses
    sqlite
    stdenv.cc.cc.lib
    wayland
    xz
    zlib
  ];

  # linked only by the bundled shiboken6 generator and by Qt plugins/QML modules
  # whose libraries aren't shipped; cascadeur itself never loads them
  autoPatchelfIgnoreMissingDeps = [ "libclang-21.so.21" ] ++ map (m: "libQt6${m}.so.6") [
    "Concurrent"
    "Designer"
    "Help"
    "LabsAnimation"
    "LabsQmlModels"
    "LabsSettings"
    "LabsSharedImage"
    "LabsWavefrontMesh"
    "MultimediaWidgets"
    "OpenGLWidgets"
    "PrintSupport"
    "QmlLocalStorage"
    "QmlXmlListModel"
    "QuickControls2FluentWinUI3StyleImpl"
    "QuickControls2Fusion"
    "QuickControls2FusionStyleImpl"
    "QuickControls2Imagine"
    "QuickControls2ImagineStyleImpl"
    "QuickControls2Material"
    "QuickControls2MaterialStyleImpl"
    "QuickControls2Universal"
    "QuickControls2UniversalStyleImpl"
    "QuickEffects"
    "QuickShapes"
    "QuickTest"
    "QuickVectorImage"
    "SpatialAudio"
    "Sql"
    "SvgWidgets"
    "Test"
    "UiTools"
    "WlShellIntegration"
    "Xml"
  ];

  runtimeDependencies = [ vulkan-loader ];

  desktopItems = [
    (makeDesktopItem {
      name = "cascadeur";
      desktopName = "Cascadeur";
      genericName = "3D Character Animation";
      exec = "cascadeur %F";
      categories = [ "Graphics" "3DGraphics" ];
    })
  ];

  installPhase = ''
    runHook preInstall

    appDir=$out/opt/cascadeur
    mkdir -p $appDir $out/bin
    cp -a . $appDir/

    addAutoPatchelfSearchPath $appDir

    # host Qt plugins (e.g. fcitx5 on QT_PLUGIN_PATH) are built against nixpkgs' Qt,
    # not the bundled 6.8, and would load a second Qt into the process.
    # fontconfig and xkbcommon are statically linked into the bundled Qt and
    # look under /etc and /usr/share, hence the two paths below
    makeWrapper $appDir/cascadeur $out/bin/cascadeur \
      --prefix PATH : $appDir \
      --set PYTHONHOME $appDir/python \
      --unset QT_PLUGIN_PATH \
      --unset QML2_IMPORT_PATH \
      --unset QML_IMPORT_PATH \
      --set-default FONTCONFIG_FILE /etc/fonts/fonts.conf \
      --set-default XKB_CONFIG_ROOT ${xkeyboard_config}/share/X11/xkb

    runHook postInstall
  '';

  meta = {
    description = "3D character animation software";
    homepage = "https://cascadeur.com/";
    license = lib.licenses.unfree;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
    mainProgram = pname;
  };
}
