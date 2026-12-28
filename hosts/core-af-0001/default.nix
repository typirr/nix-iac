{ ... }:{

  # Options

  nixpkgs.config.allowUnfree = true;

  # Imports

  imports = [
    ./hardware.nix
    ./system.nix
    ./disko.nix
    ./firewall.nix
    ./desktop.nix

    ../../users/core/default.nix
    ../../users/alpha/default.nix

    ../../modules/profiles/core.nix
    ../../modules/profiles/desktop.nix
    ../../modules/profiles/applications.nix
    ../../modules/profiles/gaming.nix
  ];

}
