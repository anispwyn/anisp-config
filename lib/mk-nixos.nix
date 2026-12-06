{
  inputs,
  overlays,
  system,
}: {
  name,
  cudaSupport ? false,
  permittedInsecurePackages ? [],
}:
inputs.nixpkgs.lib.nixosSystem {
  specialArgs = {
    inherit inputs system;
    src = ./..;
    flake = {src = ./..;};
  };

  pkgs = import inputs.nixpkgs {
    inherit system overlays;
    config = {
      allowUnfree = true;
      inherit cudaSupport permittedInsecurePackages;
    };
  };

  modules = [
    ../hosts/linux/anisp/shared/system/base.nix
    (inputs.import-tree ../modules/nixos)
    (inputs.import-tree (../hosts/linux/anisp + "/${name}"))
  ];
}
