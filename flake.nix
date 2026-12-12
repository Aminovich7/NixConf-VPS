{

    description = "My system config";

    inputs = {

     nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";

     home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    };

    outputs = { nixpkgs, home-manager, ... }: {
		nixosConfigurations = {
		nixos = nixpkgs.lib.nixosSystem {
			system = "x86_64-linux";
			modules = [
			./nixos/work-i5/configuration.nix
			home-manager.nixosModules.home-manager
            {
              home-manager.useUserPackages = true;
              home-manager.useGlobalPkgs = true;
              home-manager.users.cxy = import ./home-manager/home.nix;
              home-manager.backupFileExtension = "backup";
            }

			];
		 };
		};
	};

}
