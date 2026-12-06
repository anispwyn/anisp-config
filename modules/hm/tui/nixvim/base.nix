{
  inputs,
  lib,
  pkgs,
  ...
}: {
  imports = [inputs.nixvim.homeModules.nixvim];

  stylix.targets.nixvim.enable = false;

  programs.nixvim = {
    enable = true;
    nixpkgs.source = inputs.nixpkgs;
    luaLoader.enable = true;
    extraPackages = [pkgs.alejandra];

    wrapRc = true;
    impureRtp = false;

    withNodeJs = false;
    withPython3 = false;
  };
}
