{
  config,
  inputs,
  src,
  ...
}: {
  imports = [inputs.sops-nix.homeManagerModules.sops];

  sops = {
    defaultSopsFile = src + "/secrets/anisp.yaml";
    age.keyFile = "${config.home.homeDirectory}/.config/sops/age/keys.txt";
    age.generateKey = false;

    secrets = {
      lastfm_api_key = {};
      lastfm_password = {};
      listenbrainz_token = {};
    };
  };
}
