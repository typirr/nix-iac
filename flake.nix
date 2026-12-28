{
  description = "IaC";
  
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko/latest";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    
    nix-flatpak = { 
      url = "github:gmodena/nix-flatpak/?ref=latest";
    };

  };

  outputs = inputs@{ self, nixpkgs, home-manager, disko, nix-flatpak, ... }:{
  
    nixosConfigurations = {
      

      core-af-0001 = nixpkgs.lib.nixosSystem {
	system = "x86_64-linux";        
	specialArgs = {
          inherit inputs;
        };
	modules = [
          ./hosts/core-af-0001/default.nix
	  disko.nixosModules.disko
          nix-flatpak.nixosModules.nix-flatpak
          home-manager.nixosModules.home-manager {
            home-manager.backupFileExtension = "hmbackup";
	    home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.users.core = import ./users/core/home.nix; 
	    home-manager.users.alpha = import ./users/alpha/home.nix;
	  }
	];
      
      };
    
    };
  
  };
}
