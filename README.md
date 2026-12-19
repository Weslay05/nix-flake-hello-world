# nix-flake-hello-world

use home.file.".config/quickshell/hello-project".source =
  "${package}/share/hello-project/quickshell";

To create a link into the package in home managers module.

---

To Import a Flake input into Home-Manager or normal system layer do something like:

1. import a module

- For Home Manager: `inputs.example-module.homeManagerModules.default`
- System Wide: `inputs.example-module.nixosModules.default`

2. Activate Service

- System Wide: `services.example-module.enable = true;`
- For Home Manager: `programs.example-module.enable = true;`

You can ignore this for pure Packages then just use `inputs.example-module.packages.${pkgs.stdenv.hostPlatform.system}.default`
