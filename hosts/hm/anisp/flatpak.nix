{inputs, ...}: {
  imports = [inputs.nix-flatpak.homeManagerModules.nix-flatpak];
  services.flatpak = {
    remotes = [
      {
        name = "flathub-beta";
        location = "https://flathub.org/beta-repo/flathub-beta.flatpakrepo";
      }
      {
        name = "flathub";
        location = "https://dl.flathub.org/repo/flathub.flatpakrepo";
      }
      {
        name = "syksh";
        location = "https://flatpak.syk.sh/index.flatpakrepo";
      }
    ];
    update.onActivation = true;
    uninstallUnmanaged = true;
    packages = [
      "org.vinegarhq.Sober"
      {
        appId = "sh.syk.kanon.nightly";
        origin = "syksh";
      }
    ];
    overrides = {
      writeMode = "replace";
      settings = {
        global = {
          Context.sockets = ["wayland" "!x11" "!fallback-x11"];
          Environment = {
            # Fix un-themed cursor in some Wayland apps
            XCURSOR_PATH = "/run/host/user-share/icons:/run/host/share/icons";
          };
        };
        "org.vinegarhq.Sober".Context.filesystems = ["xdg-run/app/com.discordapp.Discord:create" "xdg-run/discord-ipc-0"];
        "sh.syk.kanon.nightly".Context.sockets = ["x11"];
      };
    };
  };
}
