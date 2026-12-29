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
      alacritty
      btop
      cowsay
      crow-translate
      deepseek-harness
      helix
      elyoffice.packages.${pkgs.stdenv.hostPlatform.system}.ely-office
      fastfetch
      fcitx5-mellow-themes
      fooyin
      genoffice
      gitkraken
      gnome-frog
      lolcat
      marktext
      nixd
      nixfmt
      oh-my-git
      ripgrep
      sourcegit
      tree
      telegram-desktop
      vscode
      wechat
      yazi
    ];
    stateVersion = "26.11";
  };
}
