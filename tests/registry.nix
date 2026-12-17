let
  config = import ../nix-flakes-registry.nix;
in
# The public replacement must be safe to import without adding any registry entries.
assert config == { nix.registry = { }; };
true
