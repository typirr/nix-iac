{ config, lib, ... }:

{
  options.custom.flatpak.packages = lib.mkOption {
    type = lib.types.listOf lib.types.str;
    default = [];
    description = "flatpaks selected by host";
  };

  config.services.flatpak = {
    enable = true;
    packages = config.custom.flatpak.packages;
  };
}
