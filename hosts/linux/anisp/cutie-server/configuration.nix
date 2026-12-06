{
  config,
  pkgs,
  ...
}: {
  boot = {
    kernelPackages = pkgs.linuxPackages_latest;
  };

  networking = {
    hostName = "cutie-server";
    interfaces.enp3s0 = {
      ipv4 = {
        addresses = [
          {
            address = "160.191.224.40";
            prefixLength = 24;
          }
        ];
      };
    };
    defaultGateway = {
      address = "160.191.224.1";
      interface = "enp3s0";
      source = "160.191.224.40";
    };
  };
  time.timeZone = "Asia/Bangkok";

  hardware = {
    graphics = {
      enable = false;
    };
  };
  system.stateVersion = "26.11";
}
