{
  pkgs,
  elyoffice,
  ...
}:

{
  imports = [
    ../../modules/home-manager/base.nix
    ../../modules/home-manager/git.nix
    ../../modules/home-manager/input-method.nix
  ];

  home = {
    packages = with pkgs; [
      age
      cowsay
      crow-translate
      deepseek-harness
      helix
      fastfetch
      fcitx5-mellow-themes
      fooyin
      gnome-frog
      lolcat
      marktext
      nixd
      nixfmt
      oh-my-git
      tree
      telegram-desktop
      vscode
      wechat
      elyoffice.packages.${pkgs.stdenv.hostPlatform.system}.ely-office
    ];
    stateVersion = "26.11";
  };
}
