rec {
  moduleRoot = ../nixos;

  modulePath = name: moduleRoot + "/${name}.nix";

  importModules = names: {
    imports = map modulePath names;
  };
}
