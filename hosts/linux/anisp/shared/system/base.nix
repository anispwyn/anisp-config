{
  config,
  flake,
  inputs,
  lib,
  pkgs,
  system,
  ...
}: {
  imports = [inputs.home-manager.nixosModules.home-manager];

  boot = {
    loader = {
      systemd-boot.enable =
        if config.boot.lanzaboote.enable or false
        then false
        else true;
      efi.canTouchEfiVariables = true;
      timeout = 0;
    };
  };

  nixpkgs = {
    overlays = [
      (final: prev: {
        inherit
          (prev.lixPackageSets.latest)
          nixpkgs-review
          nix-eval-jobs
          nix-fast-build
          colmena
          ;
      })
    ];
  };
  nix = {
    package = pkgs.lixPackageSets.latest.lix;

    settings = {
      use-cgroups = true;
      auto-optimise-store = true;
      experimental-features = ["nix-command" "flakes" "cgroups"];
      trusted-users = ["anisp" "euphie"];
      substituters = ["https://niri-epireyn.cachix.org" "https://ezkea.cachix.org" "https://nix-community.cachix.org" "https://cache.nixos-cuda.org" "https://cache.numtide.com" "https://sonora.cachix.org"];
      trusted-public-keys = ["niri-epireyn.cachix.org-1:tlVyFN7CtsDT+ZcLPS+ekFWeT1X6X4OqvWqbBMyIzFA=" "ezkea.cachix.org-1:ioBmUbJTZIKsHmWWXPe1FSFbeVe+afhfgqgTSNd34eI=" "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=" "cache.nixos-cuda.org:74DUi4Ye579gUqzH4ziL9IyiJBlDpMRn9MBN8oNan9M=" "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g=" "sonora.cachix.org-1:qbPeDsvZPbwUWHpQS5Oe0bjz5oHAVscHem+MCzwrc9Q="];
    };
  };

  services = {
    resolved = {
      enable = true;
    };
    accounts-daemon.enable = true;
    fwupd.enable = true;
  };
  xdg = {
    portal = {
      enable = config.my.desktop.enable;
    };
  };

  programs = {
    fish.enable = true;
    gnupg.agent = {
      enable = true;
      pinentryPackage = pkgs.pinentry-tty;
      enableSSHSupport = true;
    };
    virt-manager.enable = config.virtualisation.libvirtd.enable;
  };
  networking = {
    nftables.enable = true;
    networkmanager = {
      enable = true;
    };
    firewall = {
      enable = true;
      trustedInterfaces = lib.optionals config.services.tailscale.enable ["tailscale0"] ++ lib.optionals config.virtualisation.libvirtd.enable ["virbr0"];
    };
  };
  systemd = {
    services = {
      tailscaled.serviceConfig.Environment = [
        "TS_DEBUG_FIREWALL_MODE=nftables"
      ];
    };
    network.wait-online.enable = false;
  };
  boot.initrd.systemd.network.wait-online.enable = false;

  environment = {
    variables = {
      EDITOR = "nvim";
      VISUAL = "nvim";
    };
  };
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = {
      inherit inputs system;
      inherit (flake) src;
    };
  };

  programs.nh = {
    enable = true;
    clean.enable = true;
  };
}
