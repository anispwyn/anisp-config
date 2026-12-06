{...}: {
  programs = {
    foot = {
      enable = true;
      settings = {
        main.shell = "zellij -l welcome attach --create welcome"; # idk how and where this come from
      };
    };
  };
}
