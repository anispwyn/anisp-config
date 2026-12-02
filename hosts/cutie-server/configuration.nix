{pkgs, ...}: {
  imports = [
    ./nixosModules
  ];
  boot = {
    kernelPackages = pkgs.linuxPackages_latest;
  };

  networking.hostName = "cutie-server";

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
