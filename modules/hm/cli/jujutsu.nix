{...}: {
  programs.jujutsu = {
    enable = true;
    settings = {
      user = {
        name = "anispwyn";
        email = "anisphia_wynn_palettia@proton.me";
      };
      signing = {
        behavior = "keep";
        backend = "gpg";
      };
      revsets = {
        git-sign-on-push = "~signed() & mine()";
      };
    };
  };
}
