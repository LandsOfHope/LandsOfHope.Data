# Checks

LandsOfHope.Data: the game's static data, JSON schemas and generated TypeScript API — checks

<a id="cdn-data"></a>

## cdn-data

```sh
nix build .#checks.x86_64-linux.cdn-data
```

*Type:* derivation

Boots the cdn-data module and asserts Caddy serves the generated tree byte for byte.

*Source:* [checks/cdn-data.nix](cdn-data.nix)

<a id="documentation"></a>

## documentation

```sh
nix build .#checks.x86_64-linux.documentation
```

*Type:* derivation

Checks that the documentation of the flake is complete: every output states what it is and how to use it, and every public library function is documented.

<a id="flake-inputs"></a>

## flake-inputs

```sh
nix build .#checks.x86_64-linux.flake-inputs
```

*Type:* derivation

Fails a flake whose flake.lock pins a path input that resolves outside the repository.

<a id="pre-commit"></a>

## pre-commit

```sh
nix build .#checks.x86_64-linux.pre-commit
```

*Type:* derivation

Runs treefmt through this flake's formatter, plus deadnix, statix and pedantix.

<a id="readme"></a>

## readme

```sh
nix build .#checks.x86_64-linux.readme
```

*Type:* derivation

Fails when a committed README differs from the generated documentation, or when README.md and checks/README.md disagree about a check.

