{
  description = "A very basic flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
    t3code-nix.url = "github:boltflake/t3code-nix";
  };

  outputs = { self, nixpkgs, t3code-nix }: {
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
