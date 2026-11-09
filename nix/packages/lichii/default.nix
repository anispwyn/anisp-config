{
  pkgs,
  lib,
  nix-update-script,
  ...
}: let
  # Lichii's CPM manifest pins cpp-httplib v0.46.0. The version used by the
  # nixpkgs eden package (0.30.2) is older than what this fork expects.
  httplib = pkgs.httplib.overrideAttrs (finalAttrs: _: {
    version = "0.46.0";

    src = pkgs.fetchFromGitHub {
      owner = "yhirose";
      repo = "cpp-httplib";
      rev = "v${finalAttrs.version}";
      hash = "sha256-Vzr51oo344jFNwmqdtLWxClJpuCTzmnMqXyLCz8UZj4=";
    };
  });

  # Lichii registers these as CPM "download only" packages. Combined with
  # CPMUTIL_FORCE_SYSTEM, CPM errors out on them instead of downloading, so
  # point it at pre-fetched copies.
  zbic = pkgs.fetchFromGitHub {
    owner = "kinnay";
    repo = "zbic";
    rev = "11b08f2712264bbed731545085cbd9702096ceb7";
    hash = "sha256-pHvxa1gkUvQo6mUgmLWtj1kcu01BLdGmttZyb8ZAj/o=";
  };

  xxhash = pkgs.fetchFromGitHub {
    owner = "Cyan4973";
    repo = "xxHash";
    rev = "v0.8.3";
    hash = "sha256-h6kohM+NxvQ89R9NEXZcYBG2wPOuB4mcyPfofKrx9wQ=";
  };

  # Same timezone database used by nixpkgs' eden package.
  nx_tzdb = pkgs.eden.nx_tzdb;
in
  pkgs.eden.overrideAttrs (finalAttrs: oldAttrs: {
    pname = "lichii";
    version = "0.1.0-rc1-unstable-2026-11-16";

    src = pkgs.fetchFromGitHub {
      owner = "zortos293";
      repo = "Lichii";
      rev = "5a66c8959f3831aa54f8182118e1d32bfcb05f16";
      hash = "sha256-ua8/FhWn4zqlXsKN9nL5iF9RYEDDTC7HncdLmsDgD/s=";
    };

    buildInputs =
      # Replace eden's pinned httplib with the version this fork expects.
      (lib.filter (input: (input.pname or "") != "httplib") oldAttrs.buildInputs)
      ++ [
        httplib
        pkgs.sdl3
      ];

    # The upstream tests are timing sensitive and not useful for packaging.
    doCheck = false;
    checkInputs = [];

    cmakeFlags = [
      (lib.cmakeBool "BUILD_TESTING" false)
      (lib.cmakeBool "CPMUTIL_FORCE_SYSTEM" true)

      # Use the pre-built timezone database instead of downloading it.
      (lib.cmakeFeature "LICHII_TZDB_PATH" "${nx_tzdb}")

      # Optional features, matching the nixpkgs eden package.
      (lib.cmakeBool "LICHII_USE_QT_WEB_ENGINE" true)
      (lib.cmakeBool "LICHII_USE_QT_MULTIMEDIA" true)
      (lib.cmakeBool "ENABLE_QT_TRANSLATION" true)
      (lib.cmakeBool "ENABLE_LTO" true)
      (lib.cmakeBool "LICHII_INSTALL_UDEV_RULES" true)

      # ReShade FX sources are a CPM download-only package; leave the optional
      # post-processing feature disabled rather than vendoring its source.
      (lib.cmakeBool "ENABLE_RESHADE" false)

      # The build forces bundled zstd for reproducible archives. The FORCE
      # SYSTEM option takes precedence over that, so use the nixpkgs library.
      (lib.cmakeBool "zstd_FORCE_SYSTEM" true)

      # Download-only dependencies, see the let bindings above.
      (lib.cmakeBool "zbic_FORCE_BUNDLED" true)
      (lib.cmakeFeature "zbic_CUSTOM_DIR" "${zbic}")
      (lib.cmakeBool "xxhash_FORCE_BUNDLED" true)
      (lib.cmakeFeature "xxhash_CUSTOM_DIR" "${xxhash}")

      (lib.cmakeFeature "TITLE_BAR_FORMAT_IDLE" "${finalAttrs.pname} | ${finalAttrs.version} (nixpkgs) {}")
      (lib.cmakeFeature "TITLE_BAR_FORMAT_RUNNING" "${finalAttrs.pname} | ${finalAttrs.version} (nixpkgs) | {}")
    ];

    # Lichii does not use yuzu's compatibility list and installs its udev
    # rules through CMake instead of the postInstall hook inherited from eden.
    postConfigure = "";
    postInstall = "";

    meta =
      oldAttrs.meta
      // {
        description = "Experimental Nintendo Switch 2 emulator, based on Eden and Eglantine";
        homepage = "https://github.com/zortos293/Lichii";
        mainProgram = "lichii";
        maintainers = [(lib.maintainers.anispwyn or {name = "anispwyn";})];
      };

    passthru =
      oldAttrs.passthru
      // {
        inherit httplib nx_tzdb zbic xxhash;

        updateScript = nix-update-script {
          extraArgs = ["--flake" "--version=branch"];
        };
      };
  })
