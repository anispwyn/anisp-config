{pkgs, ...}: {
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
}
