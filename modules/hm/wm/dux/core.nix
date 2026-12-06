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
  imports = [
    inputs.dux.homeModules.dank-material-shell
    inputs.dux.homeModules.niri
    inputs.dux-plugin-registry.homeModules.default
  ];

  config = lib.mkIf isNiri {
    programs.dank-material-shell = {
      enable = true;
      managePluginSettings = true;
      plugins = {
        dankKDEConnect.enable = true;
      };
      systemd.enable = true;
      niri = {
        enableSpawn = false;
        includes = {
          enable = isNiri;
          override = true;
          originalFileName = "hm";
          filesToInclude = ["alttab" "layout" "wpblur" "cursor"];
        };
      };
      enableSystemMonitoring = true;
      enableCalendarEvents = false;
      enableDynamicTheming = true;
      enableAudioWavelength = true;
      enableClipboardPaste = true;
      session = let
        wp = src + "/hosts/hm/anisp/wallpapers/HLoAT6paUAA2nXU.jpg";
      in {
        wallpaperPath = wp;
        wallpaperPathLight = wp;
        wallpaperPathDark = wp;
        niriOutputSettings = {
          eDP-1 = {
            hotCorners = null;
            layout = null;
            vrrOnDemand = true;
          };
        };
        configVersion = 7;
      };
      clipboardSettings = {
        maxHistory = 1000;
        autoClearDays = 7;
      };
    };
  };
}
