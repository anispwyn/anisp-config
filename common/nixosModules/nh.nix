{config, ...}: {
  programs.nh = {
    enable = true;
    clean.enable = true;
    flake = "${config.users.users.anisp.home}/nixos";
  };
}
