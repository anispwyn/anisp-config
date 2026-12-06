{
  config,
  inputs,
  lib,
  pkgs,
  src,
  ...
}: let
  cfg = config.my.desktop;
  isPlasma = cfg.enable && cfg.preset == "kde";
in {
  imports = [
    inputs.plasma-manager.homeModules.plasma-manager
  ];

  config = lib.mkIf isPlasma {
    programs.plasma = {
      enable = true;

      kwin = {
        scripts = {
          polonium = {
            enable = true;
            settings = {
              borderVisibility = "noBorderAll";
              layout = {
                engine = "half";
                insertionPoint = "right";
              };
              maximizeSingleWindow = true;
            };
          };
        };
        tiling.padding = 1;
      };
    };
  };
}
