{
  inputs,
  config,
  lib,
  ...
}:
{
  options =
    let
      inherit (lib) mkOption types;
    in
    {
      environment = {
        defaultPersistMountpoint = mkOption {
          type = types.str;
        };
      };
      system.persist = {
        defaultMount = mkOption {
          type = types.str;
          default = config.environment.defaultPersistMountpoint;
        };
      };
    };
  imports = [ inputs.impermanence.nixosModules.impermanence ];
  config =
    let
      env = config.environment;
      defaultMnt = env.defaultPersistMountpoint;
    in
    {
      security.nix-secrets = {
        identityPaths = [
          "/persist/nix-secrets/key.txt"
        ];
      };

      environment.persistence = {
        ${defaultMnt} = {
          enable = true;
          hideMounts = true;
          directories = [
            # system
            "/var/db/sudo/lectured" # which users have received the lecture sudo outputs on first use
            "/var/lib/nixos"
            ## greeter
            "/var/cache/tuigreet" # last-logged-in user

            ## ssh
            "/etc/ssh/authorized_keys.d"
          ];
          files = [
            "/etc/machine-id"
            # ssh keys
            "/etc/ssh/ssh_host_ed25519_key"
            "/etc/ssh/ssh_host_ed25519_key.pub"
            "/etc/ssh/ssh_host_rsa_key"
            "/etc/ssh/ssh_host_rsa_key.pub"
          ];
        };
      };
    };
  meta = { };
}
