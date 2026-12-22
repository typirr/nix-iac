{
  description = "IaC";
  
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    
    sops-nix = {
      url = "github:Mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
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
      inputs.nixpkgs.follows = "nixpkgs";
    };

  };

  outputs = inputs@{ self, nixpkgs, sops-nix, home-manager, disko, nix-flatpak, ... }:{
  
    nixosConfigurations = {
      

      core-af-0001 = nixpkgs.lib.nixosSystem {
	system = "x86_64-linux";        
	specialArgs = {
          inherit inputs;
        };
	modules = [
          ./hosts/personal/core-af-0001/default.nix
          sops-nix.nixosModules.sops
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
