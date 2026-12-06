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
        layout = {
          background-color = "transparent";
          center-focused-column = "never";

          preset-column-widths = [
            {proportion = 0.15;}
            {proportion = 0.33333;}
            {proportion = 0.5;}
            {proportion = 0.66667;}
            {proportion = 0.85;}
          ];
          default-column-width.proportion = 0.5;
          shadow.enable = false;
          focus-ring.enable = false;
          border.enable = false;
          struts = {
            top = 0;
            bottom = 0;
            left = 16;
            right = 16;
          };
          gaps = 2;
        };
        debug = {
          honor-xdg-activation-with-invalid-serial = [];
        };
        animations = {
          workspace-switch.kind.spring = {
            damping-ratio = 0.80;
            stiffness = 523;
            epsilon = 0.0001;
          };
          window-open = {
            kind.easing = {
              curve = "ease-out-expo";
              duration-ms = 1400;
            };
            custom-shader.path = src + "/modules/hm/wm/niri/shaders/window-open.glsl";
          };
          window-close = {
            kind.easing = {
              curve = "ease-out-expo";
              duration-ms = 1400;
            };
            custom-shader.path = src + "/modules/hm/wm/niri/shaders/window-close.glsl";
          };
          horizontal-view-movement.kind.spring = {
            damping-ratio = 0.85;
            stiffness = 423;
            epsilon = 0.0001;
          };
          window-movement.kind.spring = {
            damping-ratio = 0.75;
            stiffness = 323;
            epsilon = 0.0001;
          };
          window-resize.kind.spring = {
            damping-ratio = 0.85;
            stiffness = 423;
            epsilon = 0.0001;
          };
          config-notification-open-close.kind.spring = {
            damping-ratio = 0.65;
            stiffness = 923;
            epsilon = 0.001;
          };
          screenshot-ui-open.kind.easing = {
            curve = "ease-out-quad";
            duration-ms = 200;
          };
          overview-open-close.kind.spring = {
            damping-ratio = 0.85;
            stiffness = 800;
            epsilon = 0.0001;
          };
        };

        blur = {
          enable = false;
          passes = 1;
        };
      };
    };
  };
}
