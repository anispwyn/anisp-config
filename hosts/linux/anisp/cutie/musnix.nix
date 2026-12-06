{
  inputs,
  pkgs,
  config,
  lib,
  ...
}: let
  inherit (lib) mkIf;

  reaperEnabled = config.home-manager.users.anisp.programs.reaper.enable;
in {
  imports = [inputs.musnix.nixosModules.musnix];

  musnix = {
    enable = mkIf reaperEnabled true;

    kernel = {
      realtime = mkIf reaperEnabled true;
      packages = pkgs.linuxPackages_latest;
    };

    rtirq = {
      enable = mkIf reaperEnabled true;
      nameList = "snd usb i8042";
    };

    rtcqs.enable = mkIf reaperEnabled true;
  };

  services.pipewire.extraConfig.pipewire."92-low-latency" = mkIf reaperEnabled {
    "context.properties" = {
      "default.clock.rate" = 48000;
      "default.clock.quantum" = 128;
      "default.clock.min-quantum" = 32;
      "default.clock.max-quantum" = 1024;
    };
  };

  services.power-profiles-daemon.enable = mkIf reaperEnabled false;
  services.irqbalance.enable = mkIf reaperEnabled false;

  security.rtkit.enable = mkIf reaperEnabled true;
}
