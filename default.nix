{
  nixpkgs,
  defaultSystems,
  ...
}:
let
  forEachSystemWith =
    systems:
    {
      nixpkgsConfig ? { },
      overlays ? [ ],
    }:
    fn:
    nixpkgs.lib.foldl nixpkgs.lib.recursiveUpdate { } (
      nixpkgs.lib.forEach systems (
        system:
        let
          pkgs = (import nixpkgs) {
            inherit system overlays;
            config = nixpkgsConfig;
          };
        in
        (fn { inherit pkgs system; })
      )
    );

  forEachSystem = systems: fn: forEachSystemWith systems { } fn;

  forEachDefaultSystemWith =
    {
      nixpkgsConfig ? { },
      overlays ? [ ],
    }:
    fn:
    forEachSystemWith defaultSystems {
      inherit nixpkgsConfig overlays;
    } fn;

  forEachDefaultSystem = fn: forEachDefaultSystemWith { } fn;
in
{
  inherit
    defaultSystems
    forEachSystem
    forEachSystemWith
    forEachDefaultSystemWith
    forEachDefaultSystem
    ;
}
