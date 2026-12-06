{pkgs, ...}: {
  services = {
    resolved = {
      settings.Resolve = {
        DNS = ["1.0.0.1" "1.1.1.1" "8.8.4.4"];
        Domains = ["~."];
      };
    };
    openssh = {
      enable = true;
      ports = [22];
      settings = {
        UseDns = true;
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
        PermitRootLogin = "no";
        AllowUsers = ["euphie"];
        Banner = "/etc/ssh/banner";
      };
    };

    tailscale = {
      openFirewall = true;
      enable = true;
      extraSetFlags = ["--ssh"];
    };
  };
  virtualisation = {
    podman = {
      enable = false;
      autoPrune.enable = true;
      dockerSocket.enable = true;
      dockerCompat = true;
      defaultNetwork.settings = {dns_enabled = true;};
    };
  };
  environment.etc."ssh/banner".text = "hello cutie\n";
}
