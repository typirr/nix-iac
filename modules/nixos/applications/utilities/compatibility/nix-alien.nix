{ ... }:

let
  nix-alien-pkgs = import (
    builtins.fetchTarball "https://github.com/thiagokokada/nix-alien/tarball/master"
  ) { };
in
{
  imports = [ ./nix-ld.nix ];

  environment.systemPackages = with nix-alien-pkgs; [
    nix-alien
  ];
}
