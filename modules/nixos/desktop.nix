{
  config,
  lib,
  ...
}: let
  cfg = config.my.desktop;
  desktopOptions = {
    enable = lib.mkEnableOption "desktop environment";
    preset = lib.mkOption {
      type = lib.types.enum ["niri" "kde" "gnome"];
      default = "niri";
      description = "Desktop preset to use (niri, kde, gnome)";
    };
  };
in {
  options.my.desktop = desktopOptions;

  config = lib.mkIf cfg.enable {
    home-manager.sharedModules = [
      {
        options.my.desktop = desktopOptions;

        config.my.desktop = {
          enable = lib.mkDefault cfg.enable;
          preset = lib.mkDefault cfg.preset;
        };
      }
    ];
  };
}
