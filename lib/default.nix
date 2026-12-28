rec {
  moduleRoot = ../modules/nixos;
  profileRoot = ../profiles;

  modulePath = name: moduleRoot + "/${name}.nix";
  profilePath = name: profileRoot + "/${name}.nix";

  importModules = names: {
    imports = map modulePath names;
  };

  importProfiles = names: {
    imports = profilePaths names;
  };

  profilePaths = names: map profilePath names;
}
