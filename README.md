# LandsOfHope.Data: the game's static data, JSON schemas and generated TypeScript API

<a id="Additional Documentation"></a>

## Additional Documentation

- [character-actions](characters/actions/README.md) — How the character action data is laid out.

<a id="Modules"></a>

## Modules

- [cdn-data](modules/README.md#cdn-data) — Serves the generated landsofhope-cdn-data tree from Caddy under a host name.

<a id="Packages"></a>

## Packages

- [docs](packages/README.md#docs) — Writes the generated documentation into the working tree, or checks that it is current and staged.
- [landsofhope-cdn-data](packages/README.md#landsofhope-cdn-data) — Generates the static JSON, schemas and TypeScript API that the game's services and frontend read.
- [publish](packages/README.md#publish) — Uploads the generated data tree to an S3-compatible bucket.

<a id="Checks"></a>

## Checks

- [cdn-data](checks/README.md#cdn-data) — Boots the cdn-data module and asserts Caddy serves the generated tree byte for byte.
- [documentation](checks/README.md#documentation) — Checks that the documentation of the flake is complete: every output states what it is and how to use it, and every public library function is documented.
- [flake-inputs](checks/README.md#flake-inputs) — Fails a flake whose flake.lock pins a path input that resolves outside the repository.
- [pre-commit](checks/README.md#pre-commit) — Runs treefmt through this flake's formatter, plus deadnix, statix and pedantix.
- [readme](checks/README.md#readme) — Fails when a committed README differs from the generated documentation, or when README.md and checks/README.md disagree about a check.

