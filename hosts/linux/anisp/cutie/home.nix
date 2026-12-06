{config, ...}: {
  home-manager.users.anisp = ../../../../hosts/hm/anisp.nix;
  programs.nh.flake = "${config.users.users.anisp.home}/nixos";
}
