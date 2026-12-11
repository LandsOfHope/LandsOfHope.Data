# Packages

LandsOfHope.Data: the game's static data, JSON schemas and generated TypeScript API — packages

<a id="docs"></a>

## docs

```sh
nix run .#docs
```

*Type:* derivation

Writes the generated documentation into the working tree, or checks that it is current and staged.

<a id="landsofhope-cdn-data"></a>

## landsofhope-cdn-data

```sh
nix build .#landsofhope-cdn-data
```

*Type:* derivation

Generates the static JSON, schemas and TypeScript API that the game's services and frontend read.

*Source:* [packages/landsofhope-cdn-data.nix](landsofhope-cdn-data.nix)

<a id="publish"></a>

## publish

```sh
nix run .#publish
```

*Type:* derivation

Uploads the generated data tree to an S3-compatible bucket.

*Source:* [packages/publish.nix](publish.nix)

