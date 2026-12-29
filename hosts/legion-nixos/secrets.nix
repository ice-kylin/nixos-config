{
  ...
}:

{
  age = {
    identityPaths = [ "/etc/agenix/host.key" ];
    secrets.github-token.file = ../../secrets/github-token.age;
  };
}
