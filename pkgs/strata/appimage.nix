{ fetchurl, appimageTools }:

rec {
  version = "0.2.27";

  src = fetchurl {
    url = "https://github.com/Niko1221/Strata/releases/download/v${version}/Strata-${version}-linux-x86_64.AppImage";
    hash = "sha256-yJsZv7c4HoMthupSnCiLmjmkIMnCh++UeV3Ax/BfpTI=";
  };

  contents = appimageTools.extract {
    pname = "strata";
    inherit version src;
  };
}
