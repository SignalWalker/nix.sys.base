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
  config =
    let
      toml = pkgs.formats.toml { };
    in
    {
      environment.etc."tuigreet/config.toml".source = toml.generate "tuigreet.toml" {
        display = {
          show_time = true;
        };
        remember = {
          username = true;
          session = true;
          user_session = true;
        };
      };
      services.greetd = {
        enable = true;
        useTextGreeter = true;
        settings = {
          default_session = {
            command = "${pkgs.tuigreet}/bin/tuigreet";
            user = "greeter";
          };
        };
      };
    };
  meta = { };
}
