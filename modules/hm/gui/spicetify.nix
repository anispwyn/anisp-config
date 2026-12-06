{
  inputs,
  pkgs,
  ...
}: {
  imports = [
    inputs.spicetify-nix.homeManagerModules.spicetify
  ];
  programs = {
    spicetify = let
      spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
    in {
      enable = true;
      enabledCustomApps = with spicePkgs.apps; [newReleases lyricsPlus betterLibrary];
      enabledExtensions = with spicePkgs.extensions;
        [trashbin shuffle powerBar wikify songStats lastfm aiBandBlocker volumePercentage beautifulLyrics adblock fullScreen]
        ++ [
          {
            src = pkgs.fetchFromGitHub {
              owner = "janakchoudharydev";
              repo = "spicetify-glide";
              rev = "edd8e64f2d5009514eacc0195c9861aefb790dd0";
              hash = "sha256-bGYTe7f9LPRrqvM9NMOB463hlSbj8kyejXs9AdvIP38=";
            };
            name = "glide.js";
          }
        ];
    };
  };
}
