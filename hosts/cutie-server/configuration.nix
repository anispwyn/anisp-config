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
  home-manager.users.euphie = ../../users/euphie/home.nix;
  programs.nh.flake = "${config.users.users.euphie.home}/nixos";

  system.stateVersion = "26.11";
}
