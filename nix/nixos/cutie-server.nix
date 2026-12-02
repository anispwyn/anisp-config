{inputs, ...}: {
  specialArgs = {
    inherit inputs;
  };

  modules = [
    ../../hosts/cutie-server
    ../../common
  ];
}
