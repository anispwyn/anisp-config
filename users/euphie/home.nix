{pkgs, ...}: {
  imports = [./homeModules];
  home = {
    shell.enableFishIntegration = true;
    homeDirectory = "/home/euphie";
    stateVersion = "26.11";
    packages = with pkgs; [
      # idk
      gnupg1
      fzf
      bat
      jq
      ripgrep
      btop
      _7zz-rar
      openssl
    ];
  };
}
