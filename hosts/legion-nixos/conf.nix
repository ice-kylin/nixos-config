{
  config,
  ...
}:

{
  nix.extraOptions = ''
    !include ${config.age.secrets.github-token.path}
  '';
}
