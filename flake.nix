{
  outputs =
    { nixpkgs, ... }:
    let
      lib = nixpkgs.lib;
      forAllSystems = lib.genAttrs lib.systems.flakeExposed;
    in
    {
      packages = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default =
            with pkgs;
            buildNpmPackage {
              pname = "unity-website";
              version = "1.0.0";
              src = ./.;

              nodejs = nodejs_24;

              npmDeps = importNpmLock { npmRoot = ./.; };

              inherit (importNpmLock) npmConfigHook;

              dontNpmInstall = true;
              npmBuildScript = "build";

              installPhase = ''
                runHook preInstall
                mkdir -p "$out"
                cp -r public/. "$out"/
                runHook postInstall
              '';
            };
        }
      );

      devShells = forAllSystems (
        system:
        let
          pkgs = nixpkgs.legacyPackages.${system};
        in
        {
          default =
            with pkgs;
            pkgs.mkShellNoCC {
              packages = [
                importNpmLock.hooks.linkNodeModulesHook
                nodejs_24
                git
                git-lfs
              ];

              npmDeps = importNpmLock.buildNodeModules {
                npmRoot = ./.;
                nodejs = nodejs_24;
              };

            };
        }
      );
    };

  inputs = {
    nixpkgs = {
      url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
    };
  };
}
