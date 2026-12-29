# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

{
  config,
  pkgs,
  ...
}:

{
  imports = [
    ./boot.nix
    ./gpu.nix
    ./hardware-configuration.nix
    ../../modules/nixos/btrfs.nix
    ../../modules/nixos/desktop.nix
    ../../modules/nixos/fcitx5.nix
    ../../modules/nixos/locale.nix
    # ../../modules/nixos/polkit.nix
    ../../modules/nixos/users.nix
  ];

  age = {
    identityPaths = [ "/etc/agenix/host.key" ];
    secrets.github-token.file = ../../secrets/github-token.age;
  };

  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  # environment.systemPackages = with pkgs; [
  #   vim # Do not forget to add an editor to edit configuration.nix! The Nano editor is also installed by default.
  #   wget
  # ];
  environment.systemPackages = with pkgs; [
    alacritty
    btrfs-progs
    fuzzel
    git
    gnomeExtensions.kimpanel
    gnomeExtensions.vitals
    openssl
    pciutils
    xwayland-satellite
  ];

  networking.hostName = "legion-nixos"; # Define your hostname.

  nix.extraOptions = ''
    !include ${config.age.secrets.github-token.path}
  '';

  nixpkgs.config = {
    allowUnfree = true;
  };

  programs = {
    google-chrome.enable = true;
    appimage = {
      enable = true;
      binfmt = true;
    };
  };

  # This option defines the first version of NixOS you have installed on this particular machine,
  # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
  #
  # Most users should NEVER change this value after the initial install, for any reason,
  # even if you've upgraded your system to a new NixOS release.
  #
  # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
  # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
  # to actually do that.
  #
  # This value being lower than the current NixOS release does NOT mean your system is
  # out of date, out of support, or vulnerable.
  #
  # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
  # and migrated your data accordingly.
  #
  # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
  system.stateVersion = "26.11"; # Did you read the comment?
}
