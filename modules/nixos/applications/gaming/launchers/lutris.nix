{ config, lib, pkgs, ... }:{

 environment.systemPackages = [
   pkgs.lutris
   pkgs.umu-launcher
   pkgs.gamescope
 ];

}

