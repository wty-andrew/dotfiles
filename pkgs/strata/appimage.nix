{ fetchurl, appimageTools }:

rec {
  version = "0.2.13";

  src = fetchurl {
    url = "https://github.com/Niko1221/Strata/releases/download/v${version}/Strata-${version}-linux-x86_64.AppImage";
    hash = "sha256-UoTjwfYnBpXIz4pgyX5oZJXVKZWp1f9dxKlLvTOt7sk=";
  };

  contents = appimageTools.extract {
    pname = "strata";
    inherit version src;
  };
}
