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
  imports = [inputs.niri.homeModules.niri];

  # xdg.configFile.niri-sidebar = {
  #   target = "niri-sidebar/config.toml";
  #   source = pkgs.writers.writeTOML "config.toml" {
  #     geometry = {
  #       width = 800;
  #       height = 530;
  #       gap = 1;
  #     };
  #     margins = {
  #       top = 50;
  #       right = 10;
  #       left = 10;
  #       bottom = 10;
  #     };
  #     interaction = {
  #       position = "right";
  #       peek = 10;
  #       focus_peek = 100;
  #       sticky = true;
  #     };
  #     window_rule = [
  #       {
  #         title = "^Picture in picture$";
  #         width = 800;
  #         height = 450;
  #         focus_peek = 510;
  #         auto_add = true;
  #       }
  #     ];
  #   };
  # };

  config = lib.mkIf isNiri {
    home.packages = with pkgs;
      [
        nautilus
        file-roller
        kdePackages.gwenview
        rose-pine-cursor
        gcr_4 # HACK https://github.com/nix-community/home-manager/issues/1454
      ]
      ++ [
        inputs.oniri.packages.${stdenv.hostPlatform.system}.default
        # inputs.kawl.packages.${stdenv.hostPlatform.system}.default
      ];
    programs.niri = {
      package = pkgs.niri-unstable;
      enable = true;
      settings = {
        xwayland-satellite.enable = true;
        xwayland-satellite.path = lib.getExe pkgs.xwayland-satellite-unstable;
        screenshot-path = "~/Pictures/Screenshots/Screenshot from %Y-%m-%d %H-%M-%S.png";
        hotkey-overlay.skip-at-startup = true;
        clipboard.disable-primary = true;
        outputs = {
          "eDP-1" = {
            enable = true;
          };
        };
        spawn-at-startup = [
          {
            argv = ["oniri" "-T" "-R"];
          }
          # {
          #   argv = ["kawl"];
          # }
          # {
          #   argv = ["niri-sidebar" "listen"];
          # }
        ];

        environment = {
          XDG_CURRENT_DESKTOP = "niri";
        };
        gestures = {
          hot-corners = {
            top-left = false;
            top-right = false;
            bottom-left = false;
            bottom-right = false;
          };
        };
        prefer-no-csd = true;
        overview.workspace-shadow.enable = false;
      };
    };
  };
}
