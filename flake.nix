{
  description = "michohl.github.io — Hugo site";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";

    # LoveIt is a hugo theme used on our server
    loveit = {
      url = "github:dillonzq/LoveIt/2cba9763f87a95c7ad8743cc2a9d73d172df3aa7";
      flake = false;
    };
  };

  outputs =
    { self, nixpkgs, flake-utils, loveit, ... }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };

        # nixpkgs' `hugo` is the extended build, matching the CI workflow.
        hugo = pkgs.hugo;

        themesDir = pkgs.runCommand "hugo-themes" { } ''
          mkdir -p $out
          ln -s ${loveit} $out/LoveIt
        '';

        hugo-wrapped = pkgs.writeShellScriptBin "hugo" ''
          exec ${hugo}/bin/hugo --themesDir ${themesDir} "$@"
        '';

        site = pkgs.stdenvNoCC.mkDerivation {
          pname = "michohl-github-io";
          version = self.rev or self.dirtyRev or "dirty";
          src = self;

          nativeBuildInputs = [ hugo ];

          buildPhase = ''
            runHook preBuild
            hugo --themesDir ${themesDir} --minify --gc --cacheDir "$(mktemp -d)" --destination public
            runHook postBuild
          '';

          installPhase = ''
            runHook preInstall
            mkdir -p $out
            cp -r public/. $out/
            runHook postInstall
          '';
        };
      in
      {
        packages.default = site;
        packages.site = site;

        apps.default = {
          type = "app";
          program = "${hugo-wrapped}/bin/hugo";
        };

        devShells.default = pkgs.mkShell {
          packages = [ hugo-wrapped pkgs.gitMinimal ];

          shellHook = ''
            echo "hugo $(hugo version | cut -d' ' -f2)"
            echo "Run locally with hugo server -DF"
          '';
        };
      }
    );
}
