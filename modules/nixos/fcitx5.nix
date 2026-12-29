{
  lib,
  ...
}:

{
  environment.variables = {
    # GTK_IM_MODULE = lib.mkForce "fcitx";
    QT_IM_MODULE = lib.mkForce "fcitx";
    XMODIFIERS = lib.mkForce "@im=fcitx";
    # QT_IM_MODULES = lib.mkForce "wayland;fcitx";
  };
}
