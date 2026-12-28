{
  ...
}:

{
  environment.variables = {
    EDITOR = "vim";
  };

  hardware.enableRedistributableFirmware = true;

  # Configure network connections interactively with nmcli or nmtui.
  networking.networkmanager.enable = true;

  nix.settings = {
    auto-optimise-store = true;
    substituters = [ "https://mirrors.cernet.edu.cn/nix-channels/store" ];
    experimental-features = [
      "nix-command"
      "flakes"
    ];
  };

  zramSwap = {
    enable = true;
    algorithm = "zstd";
  };
}
