{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
    t3code-nix.url = "github:boltflake/t3code-nix";
    home-manager.url = "github:nix-community/home-manager";
  };

  outputs = inputs@{ self, nixpkgs, t3code-nix, home-manager }: {
    nixosConfigurations.ege-latitude = nixpkgs.lib.nixosSystem {
	modules = [
	  ./configuration.nix
	  t3code-nix.nixosModules.default
	  {
	    programs.t3code = {
	      enable = true;
	      providers = ["claude" "codex"];
	      channel = "nightly";
	    };
	  }
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs; };
            home-manager.users.egef = ./home.nix;
          }
        ];
    };
  };

#   outputs = inputs: {
#     packages = builtins.mapAttrs (system: pkgs: {
#       hello = pkgs.hello;
# 
#       default = inputs.self.packages.${system}.hello;
#     }) inputs.nixpkgs.legacyPackages;
#   };
}
