NIX_INSTANTIATE ?= nix-instantiate
NIXFMT ?= nixfmt

.PHONY: check parse format-check test

check: parse format-check test

parse:
	$(NIX_INSTANTIATE) --parse nix-flakes-registry.nix > /dev/null

format-check:
	$(NIXFMT) --check nix-flakes-registry.nix tests/registry.nix

test:
	$(NIX_INSTANTIATE) --eval --strict tests/registry.nix
