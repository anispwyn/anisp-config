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
  config = lib.mkIf isPlasma {
    programs.plasma = {
      dataFile = {
      };
    };
  };
}
