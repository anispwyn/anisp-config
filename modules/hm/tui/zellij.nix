{config, ...}: {
  programs = {
    zellij = {
      enable = config.programs.foot.enable;
      settings = {
        simplified_ui = true;
        pane_frames = false;
      };
    };
  };
}
