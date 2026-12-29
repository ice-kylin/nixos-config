{
  pkgs,
  lib,
  # windinput,
  ...
}:

let
  rime-wanxiang-base = pkgs.fetchzip {
    url = "https://cnb.cool/amzxyz/rime-wanxiang/-/releases/download/v18.4.2/rime-wanxiang-base.zip";
    hash = "sha256-4D1ECQvZEpLUKanpVXfCMII6DeASsBwbnGt/x4enMC4=";
    stripRoot = false;
  };

  wanxiang-lts-zh-hans = pkgs.fetchurl {
    url = "https://cnb.cool/amzxyz/rime-wanxiang/-/releases/download/model/wanxiang-lts-zh-hans.gram";
    hash = "sha256-9SQpnjQneIPzYGjsLNA2uskdFmVsOfZieckUCKoKdCs=";
  };
in
{
  i18n.inputMethod = {
    enable = true;
    type = lib.mkForce "fcitx5";
    fcitx5 = {
      waylandFrontend = true;
      addons = with pkgs; [
        fcitx5-gtk
        fcitx5-rime
        # qt6Packages.fcitx5-chinese-addons
        # rime-data
        # windinput.packages.${pkgs.stdenv.hostPlatform.system}.windinput
      ];
    };
  };

  xdg.dataFile = {
    "fcitx5/rime" = {
      source = rime-wanxiang-base;
      recursive = true;
    };
    "fcitx5/rime/wanxiang-lts-zh-hans.gram".source = wanxiang-lts-zh-hans;
  };
}
