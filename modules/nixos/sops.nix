{
  config,
  inputs,
  src,
  ...
}: {
  imports = [inputs.sops-nix.nixosModules.sops];

  sops = {
    defaultSopsFile = src + "/secrets/anisp.yaml";

    age.keyFile = "/var/lib/sops/keys.txt";
    age.generateKey = false;

    secrets = {
      nextdns_profile = {};
      wifi_ssid_name = {};
      wifi_username = {};
      wifi_password = {};
    };

    templates = {
      wifi = {
        content = ''
          SSID_NAME="${config.sops.placeholder.wifi_ssid_name}";
          USERNAME="${config.sops.placeholder.wifi_username}";
          PASSWORD="${config.sops.placeholder.wifi_password}";
        '';
        mode = "0400";
      };
    };
  };
}
