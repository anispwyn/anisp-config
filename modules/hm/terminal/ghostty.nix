{...}: {
  programs = {
    ghostty = {
      enable = true;
      systemd = {
        enable = true;
      };
      installBatSyntax = true;
      installVimSyntax = true;
      settings = {
        language = "en";
        cursor-click-to-move = true;
        mouse-hide-while-typing = true;
        notify-on-command-finish = "unfocused";
        notify-on-command-finish-after = "2m";
        link-previews = true;
        window-padding-x = 0;
        window-padding-y = 0;
        window-inherit-working-directory = false;
        tab-inherit-working-directory = true;
        split-inherit-working-directory = true;
        focus-follows-mouse = true;
        clipboard-write = "allow";
        quick-terminal-position = "top";
        gtk-quick-terminal-layer = "overlay";
        async-backend = "io_uring";
        auto-update = "off";
        cursor-style = "block";
        shell-integration-features = "ssh-terminfo,ssh-env";
      };
    };
  };
}
