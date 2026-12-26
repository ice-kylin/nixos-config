{
  ...
}:

{
  nixpkgs.config = {
    allowUnfree = true;
  };

  zramSwap = {
    enable = true;
    algorithm = "zstd";
  };

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  hardware.enableRedistributableFirmware = true;

  nix.settings.substituters = [ "https://mirrors.cernet.edu.cn/nix-channels/store" ];
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
}
