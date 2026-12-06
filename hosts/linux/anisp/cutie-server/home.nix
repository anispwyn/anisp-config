{config, ...}: {
  home-manager.users.euphie = ../../../../hosts/hm/euphie.nix;
  programs.nh.flake = "${config.users.users.euphie.home}/nixos";
}
