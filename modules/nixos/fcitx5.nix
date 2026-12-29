{
  lib,
  ...
}:

{
  environment.variables = {
    QT_IM_MODULE = lib.mkForce "fcitx";
    XMODIFIERS = lib.mkForce "@im=fcitx";
  };
}
