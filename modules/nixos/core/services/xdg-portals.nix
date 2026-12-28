{ config, lib, ... }:

{
  options.custom.xdg.portals = {
    implementations = lib.mkOption {
      type = lib.types.listOf lib.types.package;
      default = [];
      description = "portal implementations selected by the host";
    };

    config = lib.mkOption {
      type = lib.types.attrsOf (
        lib.types.attrsOf (lib.types.listOf lib.types.str)
      );

      default = {
        common.default = [ "gtk" ];
      };

      description = "portal routing configuration selected by the host";
    };
  };

  config.xdg.portal = {
    enable = true;
    extraPortals = config.custom.xdg.portals.implementations;
    config = config.custom.xdg.portals.config;
  };
}
