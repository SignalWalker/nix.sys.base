{
  config,
  pkgs,
  lib,
  ...
}:
{
  options =
    let
      inherit (lib) types mkEnableOption mkOption;
    in
    { };
  config =
    let
      unbound = config.services.unbound;
    in
    {
      services.resolved.enable = lib.mkForce false;

      environment.persistence.${config.system.persist.defaultMount} = {
        directories = [
          {
            directory = unbound.stateDir;
            mode = "u=rwx,g=rx,o=";
            user = unbound.user;
            group = unbound.group;
          }
        ];
      };

      services.unbound = {
        enable = true;
        resolveLocalQueries = true;
        enableRootTrustAnchor = true;
        settings = {
          server = {
            qname-minimisation = true;
          };

          forward-zone = [
            {
              name = ".";
              forward-tls-upstream = true;
              forward-addr = [
                "9.9.9.9@853#dns.quad9.net"
                "149.112.112.112@853#dns.quad9.net"
                "2620:fe::10#dns.quad9.net"
                "2620:fe::fe#dns.quad9.net"
              ];
            }
          ];
        };
      };
    };
  meta = { };
}
