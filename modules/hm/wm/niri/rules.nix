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
        layer-rules = [
          {
            matches = [{namespace = "^dux:.*";}];
            place-within-backdrop = true;
            background-effect.xray = false;
          }
          {
            matches = [{namespace = "^dux:notification.*$";}];
            block-out-from = "screencast";
          }
        ];
        window-rules = [
          # {
          #   matches = [{is-floating = true;}];
          #   min-width = 100;
          #   min-height = 100;
          # }
          {
            matches = [{title = ".env";}];
            block-out-from = "screencast";
          }
          {
            matches = [{app-id = "^org\\.wezfurlong\\.wezterm$";}];
            default-column-width = {};
          }
          {
            matches = [{app-id = "^org\\.gnome\\.";}];
            draw-border-with-background = false;
            geometry-corner-radius = let
              r = 12.0;
            in {
              top-left = r;
              top-right = r;
              bottom-left = r;
              bottom-right = r;
            };
            clip-to-geometry = true;
          }
          {
            matches = [
              {app-id = "^gnome-control-center$";}
              {app-id = "^pavucontrol$";}
              {app-id = "^nm-connection-editor$";}
            ];
            default-column-width.proportion = 0.5;
            open-floating = false;
          }
          {
            matches = [
              {app-id = "^gnome-calculator$";}
              {app-id = "^galculator$";}
              {app-id = "^blueman-manager$";}
              {app-id = "^org\\.gnome\\.Nautilus$";}
              {app-id = "^steam$";}
              {app-id = "^xdg-desktop-portal$";}
            ];
            open-floating = true;
          }
          {
            matches = [
              {app-id = "^org\\.wezfurlong\\.wezterm$";}
              {app-id = "Alacritty";}
              {app-id = "zen-twilight";}
              {app-id = "com.mitchellh.ghostty";}
              {app-id = "kitty";}
            ];
            draw-border-with-background = false;
          }
          {
            matches = [
              {
                app-id = "firefox$";
                title = "^Picture-in-Picture$";
              }
              {app-id = "zoom";}
              {
                title = "^Picture in picture$"; # vivaldi
              }
            ];
            open-floating = true;
          }
          {
            matches = [{app-id = "org.quickshell$";}];
            open-floating = true;
            background-effect.xray = false;
          }
        ];
      };
    };
  };
}
