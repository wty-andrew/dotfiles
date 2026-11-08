{
  lib,
  appimageTools,
  fetchurl,
}:

let
  pname = "browseros";
  version = "0.52.1.1";

  src = fetchurl {
    url = "https://github.com/browseros-ai/BrowserOS/releases/download/browserclaw/v0.52.0/BrowserOS_neo_v${version}_x64.AppImage";
    hash = "sha256-xiwFDB/Wdih7EbIDKUqwXI7mrYrvojaarb2gs34aE3k=";
  };

  appimageContents = appimageTools.extract { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraInstallCommands = ''
    install -Dm444 ${appimageContents}/browserclaw.desktop $out/share/applications/browseros.desktop

    substituteInPlace $out/share/applications/browseros.desktop \
      --replace-fail 'Exec=AppRun' 'Exec=${pname}'

    cp -r ${appimageContents}/usr/share/icons $out/share/
  '';

  meta = {
    description = "Open-source, agentic Chromium-based browser";
    homepage = "https://browseros.com";
    license = lib.licenses.agpl3Only;
    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
    platforms = [ "x86_64-linux" ];
    mainProgram = pname;
  };
}
