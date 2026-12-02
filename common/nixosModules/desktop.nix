{
  config,
  lib,
  ...
}: let
  cfg = config.my.desktop;
  presetName =
    if cfg.preset != null
    then cfg.preset
    else cfg.presets;
in {
  imports = [
    ./desktop/niri.nix
    ./desktop/kde.nix
    ./desktop/gnome.nix
  ];

  options.my.desktop = {
    enable = lib.mkEnableOption "desktop environment";
    presets = lib.mkOption {
      type = lib.types.enum ["niri" "kde" "gnome"];
      default = "niri";
      description = "Desktop preset to use (niri, kde, gnome)";
    };
    preset = lib.mkOption {
      type = lib.types.nullOr (lib.types.enum ["niri" "kde" "gnome"]);
      default = null;
      description = "Alias for presets";
    };
  };

  config = lib.mkIf cfg.enable {
    home-manager.sharedModules = [
      {
        options.my.desktop = {
          enable = lib.mkEnableOption "desktop environment";
          presets = lib.mkOption {
            type = lib.types.enum ["niri" "kde" "gnome"];
            default = "niri";
            description = "Desktop preset to use (niri, kde, gnome)";
          };
          preset = lib.mkOption {
            type = lib.types.nullOr (lib.types.enum ["niri" "kde" "gnome"]);
            default = null;
            description = "Alias for presets";
          };
        };

        config.my.desktop = {
          enable = lib.mkDefault cfg.enable;
          presets = lib.mkDefault presetName;
        };
      }
    ];
  };
}
