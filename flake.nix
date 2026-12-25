{
  description = "michohl.github.io — Hugo site";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";

    # LoveIt is a git submodule, and flakes never fetch submodules.
    # For reproducibility, pin the commit from `git submodule status`:
    #   url = "github:dillonzq/LoveIt/<commit-sha>";
    loveit = {
      url = "github:dillonzq/LoveIt";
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

        # themesDir/LoveIt -> the flake input. Nothing is written into the repo,
        # so the submodule checkout stays a real directory and `git status` works.
        themesDir = pkgs.runCommand "hugo-themes" { } ''
          mkdir -p $out
          ln -s ${loveit} $out/LoveIt
        '';

        # Use the local submodule checkout if present (normal authoring),
        # otherwise fall back to the flake-pinned theme.
        hugo-wrapped = pkgs.writeShellScriptBin "hugo" ''
          if [ -d themes/LoveIt/layouts ]; then
            exec ${hugo}/bin/hugo "$@"
          else
            exec ${hugo}/bin/hugo --themesDir ${themesDir} "$@"
          fi
        '';

        site = pkgs.stdenvNoCC.mkDerivation {
          pname = "michohl-github-io";
          version = self.rev or self.dirtyRev or "dirty";
          src = self;

          nativeBuildInputs = [ hugo ];

          buildPhase = ''
            runHook preBuild
            hugo --themesDir ${themesDir} --minify --gc --cacheDir .hugo_cache --destination public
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
            if [ ! -d themes/LoveIt/layouts ]; then
              echo "themes/LoveIt not checked out — run: git submodule update --init --recursive" >&2
            fi
          '';
        };
      }
    );
}
