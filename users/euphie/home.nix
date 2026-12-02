{}: {
  imports = [./homeModules];
  home = {
    shell.enableFishIntegration = true;
    homeDirectory = "/home/anisp";
    stateVersion = "26.11";
  };
}
