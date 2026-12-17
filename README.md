<p align="center"><img src="docs/assets/banner.png" alt="nix-flakes-public: A public stub that stands in for the private nix-flakes repository" width="880"></p>

<p align="center"><strong>A public stub that stands in for the private nix-flakes repository</strong></p>

<p align="center"><a href="https://github.com/conao3/nix-flakes-public/stargazers"><img src="https://img.shields.io/github/stars/conao3/nix-flakes-public?style=flat" alt="GitHub stars"></a></p>

<h1>nix-flakes-public</h1>

Public compatibility stub for repositories that expect `conao3/nix-flakes` as a sibling checkout.

The private `conao3/nix-flakes` repository contains personal development flakes. This public
repository provides the same minimal file interface for users who do not have access to the private
repository.

## Usage

Clone this repository as `nix-flakes` next to `nixos-configuration`:

```sh
git clone https://github.com/conao3/nixos-configuration
git clone https://github.com/conao3/nix-flakes-public nix-flakes
cd nixos-configuration
nix flake lock --update-input nix-flakes
```

## Development checks

Run `make check` with GNU Make, Nix, and the official Nix formatter (`nixfmt`) on
your PATH. The check parses the module, verifies its formatting, and evaluates
it to ensure it still supplies an empty `nix.registry` and no other settings.
It does not build anything or apply the module to your system.
