{
  config,
  lib,
  pkgs,
  ...
}: let
  cfg = config.my.desktop;
in {
  config = lib.mkIf (cfg.enable && cfg.preset == "niri") {
    programs.niri = {
      enable = true;
      package = pkgs.niri-unstable;
    };

    security.polkit.enable = true;

    xdg.portal = {
      enable = true;
      configPackages = [pkgs.gnome-session];
      extraPortals = [pkgs.xdg-desktop-portal-gtk];
    };
  };
}
