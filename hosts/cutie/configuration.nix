{
  config,
  pkgs,
  lib,
  ...
}: {
  boot = {
    kernelParams = [
      "idle=poll"
      # "clearcpuid=514"
      # "vsyscall=emulate"
    ];
    kernelModules = ["ntsync"];
    kernel = {
      # sysctl = {
      #   "vm.max_map_count" = 2147483642;
      # };
    };
    kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;
  };

  networking = {
    hostName = "cutie";
    # kdeconnect
    firewall = {
      allowedTCPPortRanges = [
        {
          from = 1714;
          to = 1764;
        }
      ];
      allowedUDPPortRanges = [
        {
          from = 1714;
          to = 1764;
        }
      ];
    };
  };

  time.timeZone = "Asia/Bangkok";

  services = {
    xserver = {
      videoDrivers = ["nvidia"];
    };
  };
  hardware = {
    keyboard = {
      qmk.enable = true;
    };
    graphics = {
      enable = true;
      enable32Bit = true;
    };
    nvidia = {
      open = true;
      branch = "bleeding_edge";
      dynamicBoost.enable = true;
      prime = {
        offload.enable = true;
        offload.enableOffloadCmd = true;
        amdgpuBusId = "PCI:7@0:0:0";
        nvidiaBusId = "PCI:1@0:0:0";
      };
    };
    bluetooth.enable = true;
  };
  users.users.anisp = {
    shell = pkgs.fish;
    isNormalUser = true;
    extraGroups = [
      "libvirtd"
      "wheel"
      "networkmanager"
      "input"
      "podman"
      "docker"
      "audio" # musnix
    ];
    openssh = {
      authorizedKeys.keys = ["ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIOHDiVWG/LvNyd46LYg3aqCEqXOdMVxGAO+lMY5Je65m"];
    };
  };
  home-manager.users.anisp = ../../users/anisp/home.nix;
  programs.nh.flake = "${config.users.users.anisp.home}/nixos";
  environment = {
    systemPackages = with pkgs;
      [
        omen-fan
        git
        (steam.override {
          extraLibraries = p:
            with p; [
              xdg-utils
              libxscrnsaver
              libXxf86vm
              nspr
            ];
        }).run-free
      ]
      ++ lib.optionals config.virtualisation.libvirtd.enable [pkgs.dnsmasq];

    sessionVariables.NIXOS_OZONE_WL = 1;
    pathsToLink = [
      "/share/applications"
      "/share/xdg-desktop-portal"
      "/share/color-schemes"
      "/share/plasma"
    ];
    etc."omen-fan/config.toml" = {
      text = ''
        [service]
        TEMP_CURVE = [50, 60, 70, 80, 87, 93]
        SPEED_CURVE = [20, 40, 60, 70, 85, 100]
        IDLE_SPEED = 0
        POLL_INTERVAL = 1

        [script]
        BYPASS_DEVICE_CHECK = 1
      '';
    };
  };

  fonts = {
    enableDefaultPackages = true;
    fontconfig = {
      enable = true;
      defaultFonts.sansSerif = ["Noto Sans Thai"];
    };
    packages = with pkgs; [
      noto-fonts
      google-fonts
      noto-fonts-cjk-sans
      noto-fonts-color-emoji
      googlesans-code-nerd
    ];
  };

  programs = {
    gamescope.enable = true;
    steam = {
      enable = true;
      package = pkgs.steam.override {
        extraLibraries = p:
          with p; [
            libxscrnsaver
          ];
      };
    };
    gamemode.enable = true;
  };

  system.stateVersion = "25.11";
}
