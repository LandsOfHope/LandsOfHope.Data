{
  pkgs,
  ...
}:
pkgs.stdenv.mkDerivation rec {
  inherit ((builtins.fromJSON (builtins.readFile ../package.json))) version;
  buildPhase = ''
    runHook preBuild
    set -euxo pipefail

    bun .scripts/generate_all_json
    bun .scripts/generate_id_schemas
    bun .scripts/generate_other_schemas
    bun .scripts/validate
    bun .scripts/compile_schemas
    (find schemas -name '*.json' | xargs -n1 -P0 bun .scripts/generate_api_ts.ts)
    bun .scripts/generate_search_indexes
    biome check api/ --write || true

    runHook postBuild
  '';
  bunDeps = pkgs.bun2nix.fetchBunDeps {
    bunNix = pkgs.runCommand "generate-bun-nix" { } ''
      ${pkgs.bun2nix}/bin/bun2nix -l ${src}/.scripts/bun.lock -o $out
    '';
  };
  bunRoot = ".scripts";
  dontFixup = true;
  installPhase = ''
    runHook preInstall
    mkdir -p $out
    rsync --archive --whole-file --one-file-system --safe-links --prune-empty-dirs --exclude-from='.scripts/dist-exclude.txt' ./ $out/
    runHook postInstall
  '';
  meta.description = "Generates the static JSON, schemas and TypeScript API that the game's services and frontend read.";
  nativeBuildInputs = [
    pkgs.bun2nix.hook
    pkgs.bun
    pkgs.biome
    pkgs.rsync
  ];
  pname = "landsofhope-cdn-data";
  src = ../.;
  strictDeps = true;
}
