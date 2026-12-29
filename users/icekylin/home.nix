{
  ...
}:

{
  imports = [
    ./app.nix
    ../../modules/home-manager/base.nix
    ../../modules/home-manager/fcitx5.nix
    ../../modules/home-manager/git.nix
  ];

  home = {
    stateVersion = "26.11";
  };
}
