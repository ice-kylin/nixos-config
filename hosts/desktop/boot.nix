{ ... }:

{
  # Use the systemd-boot EFI boot loader.
  boot.loader.systemd-boot.enable = false;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.grub = {
    enable = true;
    efiSupport = true;
    device = "nodev";
    useOSProber = true;
  };
  boot.loader.grub.extraEntries = ''
    menuentry "Windows Boot Manager" {
      insmod part_gpt
      insmod fat
      insmod search_fs_uuid
      insmod chain
      search --fs-uuid --set=root 0EF2-BC21
      chainloader /EFI/Microsoft/Boot/bootmgfw.efi
    }
  '';

  boot.resumeDevice = "/dev/disk/by-uuid/dca90f43-7e67-4524-a43e-d572387e4a5a;";
}
