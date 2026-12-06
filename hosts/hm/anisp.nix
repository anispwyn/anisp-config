{inputs, ...}: {
  imports = [
    (inputs.import-tree ../../modules/hm)
    (inputs.import-tree ./anisp)
  ];

  home = {
    shell.enableFishIntegration = true;
    homeDirectory = "/home/anisp";
    stateVersion = "25.11";
  };
}
