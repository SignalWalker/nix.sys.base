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
    {
      system.btrfsRoot = {
        device = mkOption {
          type = types.str;
          example = "/dev/disk/by-id/nvme-eui.e8238fa6bf530001001b444a466e9126";
          description = "the path to the root device";
        };
        swap = {
          size = mkOption {
            type = types.str;
            example = "8G";
            description = "size of swapfile";
          };
        };
        hibernation = {
          enable = mkEnableOption "hibernation support for btrfs-root";
          offset = mkOption {
            type = types.int;
          };
        };
      };
    };
  disabledModules = [ ];
  imports = lib.listFilePaths ./btrfs;
  config = {
    boot.loader.grub = {
      device = "nodev"; # FIX :: why???
    };
    # disable copy-on-write for the system journal
    systemd.tmpfiles.settings = {
      "10-var-log-journal" = {
        "/var/log/journal" = {
          "h".argument = "C";
        };
      };
    };
  };
  meta = { };
}
