{
  inputs,
  pkgs,
  ...
}: {
  imports = [
    inputs.stylix.nixosModules.stylix
  ];
  stylix = {
    enable = true;

    base16Scheme = "${inputs.tt-schemes}/base16/rose-pine.yaml";
    polarity = "dark";
    targets = {
      fontconfig.enable = true;
    };

    fonts = {
      sizes = {
        applications = 10;
        terminal = 10;
        desktop = 10;
        popups = 10;
      };
      sansSerif = {
        package = pkgs.noto-fonts;
        name = "Noto Sans";
      };
      monospace = {
        package = pkgs.googlesans-code-nerd;
        name = "Google Sans Code Nerd Font";
      };
    };
  };
}
