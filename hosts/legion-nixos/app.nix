{
  pkgs,
  ...
}:

{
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
}
