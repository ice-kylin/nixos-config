{
  pkgs,
}:

let
  pname = "genoffice";
  version = "0.15.893";

  src = pkgs.fetchurl {
    url = "https://github.com/genspark-ai/genoffice/releases/download/v${version}/GenOffice-${version}.AppImage";
    hash = "sha256-X6+4AZA2jU1tB73Zc+uMocHZgWQrRTTjSYtjm+jMwi4=";
  };

  wrapped = pkgs.appimageTools.wrapType2 {
    inherit pname version src;
    extraPkgs =
      p: with p; [
        nss
        nspr
        atk
        cups
        libdrm
        mesa
        gtk3
        pango
        cairo
        libxkbcommon
        alsa-lib
      ];
  };
in
pkgs.symlinkJoin {
  name = "${pname}-${version}";
  paths = [
    wrapped
    (pkgs.makeDesktopItem {
      name = pname;
      desktopName = "GenOffice";
      exec = "${wrapped}/bin/${pname} %U";
      terminal = false;
      categories = [ "Office" ];
    })
  ];
  meta.mainProgram = pname;
}
