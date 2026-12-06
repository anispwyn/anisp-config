{
  config,
  inputs,
  lib,
  pkgs,
  src,
  ...
}: let
  cfg = config.my.desktop;
  isNiri = cfg.enable && cfg.preset == "niri";
in {
  config = lib.mkIf isNiri {
    programs.niri = {
      settings = {
        input = {
          focus-follows-mouse = {
            enable = true;
          };
          touchpad = {
            tap = true;
            natural-scroll = true;
          };
          keyboard = {
            repeat-rate = 100;
            repeat-delay = 200;
            xkb = {
              layout = "us,th";
              options = "grp:alt_shift_toggle";
            };
          };
        };
      };
    };
  };
}
