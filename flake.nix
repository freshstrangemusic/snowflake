{
  description = "flake utilities";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    systems.url = "github:nix-systems/default";
  };

  outputs =
    {
      self,
      nixpkgs,
      systems,
    }:
    {
      lib = (
        import ./default.nix {
          inherit nixpkgs;
          defaultSystems = import systems;
        }
      );

      templates = {
        custom-systems = {
          path = ./templates/custom-systems;
          description = "A flake using forEachSystem and a list of custom systems";
        };

        default = {
          path = ./templates/default;
          description = "A flake using forEachDefaultSystem";
        };

        rust = {
          path = ./templates/rust;
          description = "A flake with nix-overlay and naersk using forEachDefaultSystem";
        };
      };
    };
}
