{
  description = "My Hello World project";
  inputs = {
    #custom-repo = { url = "", inputs.nixpkgs.follows = "nixpkgs"; };
  };
  outputs = { self, nixpkgs, ... }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;
    in {
      packages = forAllSystems (system: {
        default = nixpkgs.legacyPackages.${system}
          .callPackage ./default.nix {
            # Here you can pass things like: quickshellPackage = quickshell.packages.${system}.default;
          };
      });
      
      homeManagerModules.default = {
        imports = [ ./home-module.nix ];
        _module.args.self = self;
      };
    };
}