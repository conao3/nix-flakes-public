# nix-flakes-public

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

