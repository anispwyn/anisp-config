{pkgs, ...}: {
  imports = [
    ./nixosModules
  ];
  boot = {
    kernelPackages = pkgs.linuxPackages_latest;
  };

  networking = {
    hostName = "cutie-server";
    interfaces.enp3s0 = {
      ipv4 = {
        addresses = [
          {
            addresses = "160.191.224.40";
            prefixLength = 24;
          }
        ];
      };
    };
    defaultGateway = {
      address = "160.191.224.40";
      interface = "enp3s0";
      source = "160.191.224.1";
    };
  };
  time.timeZone = "Asia/Bangkok";

  hardware = {
    graphics = {
      enable = false;
    };
  };
  users.users.euphie = {
    shell = pkgs.fish;
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
      "input"
      "podman"
      "docker"
    ];
    openssh = {
      authorizedKeys.keys = ["ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGgzejsRlp2Qr+HV+1W7rDWLTMZi+NBHYG6pXG7vKAmZ anisp@cutie"];
    };
  };

  system.stateVersion = "26.11";
}
