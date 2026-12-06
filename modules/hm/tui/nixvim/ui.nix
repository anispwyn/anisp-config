{
  inputs,
  lib,
  pkgs,
  ...
}: {
  programs.nixvim = {
    colorschemes.rose-pine = {
      enable = true;
      settings = {
        variant = "main";
        dark_variant = "main";
        dim_inactive_windows = false;
        styles = {
          transparency = false;
        };
      };
    };
  };
}
