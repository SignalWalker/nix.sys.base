{
  config,
  pkgs,
  lib,
  ...
}:
{
  options = { };
  disabledModules = [ ];
  imports = [ ];
  config = {
    programs.atop = {
      enable = true;
      atopgpu = {
        enable = true;
      };
      atopRotateTimer = {
        enable = true;
      };
      atopService = {
        enable = true;
      };
      atopacctService = {
        enable = true;
      };
      netatop = {
        enable = true;
      };
      # setuidWrapper = {
      #   enable = true;
      # };
      settings = {
        flags = "B"; # default to bar graph mode
      };
    };
  };
  meta = { };
}
