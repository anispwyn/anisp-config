{inputs, ...}: {
  imports = [inputs.reaper-flake.homeModules.reaper];

  programs.reaper = {
    enable = false;

    extensions.reapack = {
      enable = true;
      synchronizeOnActivation = true;
      installNewPackagesWhenSynchronizing = false;
      promptToUninstallObsoletePackages = true;
    };
  };
}
