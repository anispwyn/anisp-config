{
  config,
  lib,
  pkgs,
  ...
}: {
  programs.vivaldi = {
    package = pkgs.vivaldi.override {
      proprietaryCodecs = true;
      enableWidevine = true;
    };
    commandLineArgs =
      [
        "--password-store=gnome-libsecret"
      ]
      ++ (lib.optional
        (config.stylix.polarity == "dark")
        "--force-dark-mode");
    enable = true;
    extensions = [
      {id = "lppmekppnliemjclknbagdhoocikieoi";} # 7tv
      {id = "hhinaapppaileiechjoiifaancjggfjm";} # web-scrobbler
      {id = "ghmbeldphafepmbegfdlkpapadhbakde";} # proton pass
      {id = "jgejdcdoeeabklepnkdbglgccjpdgpmf";} # oldtwitter
      {id = "mnjggcdmjocbbbhaepdhchncahnbgone";} # sponsorblock
      {id = "cjpalhdlnbpafiamejdnhcphjbkeiagm";} # ublock origin
      {id = "likgccmbimhjbgkjambclfkhldnlhbnn";} # yomitan
      {id = "jdkknkkbebbapilgoeccciglkfbmbnfm";} # Apollo graphql devtools
      {id = "bpaoeijjlplfjbagceilcgbkcdjbomjd";} # TTV lol pro
      {id = "gppongmhjkpfnbhagpmjfkannfbllamg";} # wappalyzer
      {id = "bhchdcejhohfmigjafbampogmaanbfkg";} # user agent switcher
      {id = "effdbpeggelllpfkjppbokhmmiinhlmg";} # better lyrics
      {id = "mffpncjphfmkppebdoaehdlnagnlpfai";} # shaders for ^
    ];
  };
}
