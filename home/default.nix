{
  pkgs,
  elyoffice,
  ...
}:

{
  home.packages = with pkgs; [
    cowsay
    deepseek-harness
    fastfetch
    fooyin
    lolcat
    marktext
    oh-my-git
    tree
    telegram-desktop
    vscode
    elyoffice.packages.${pkgs.stdenv.hostPlatform.system}.ely-office
  ];

  programs.git = {
    enable = true;
    settings.user = {
      name = "icekylin";
      email = "56141162+ice-kylin@users.noreply.github.com";
    };
    settings = {
      init.defaultBranch = "main";
    };
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    settings."*" = {
      ForwardAgent = false;
      AddKeysToAgent = "no";
      Compression = false;
      ServerAliveInterval = 0;
      ServerAliveCountMax = 3;
      HashKnownHosts = false;
      UserKnownHostsFile = "~/.ssh/known_hosts";
      ControlMaster = "no";
      ControlPath = "~/.ssh/master-%r@%n:%p";
      ControlPersist = "no";
    };
  };

  home.stateVersion = "26.11";
}
