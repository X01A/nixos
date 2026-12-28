#!/usr/bin/env bash
set -euo pipefail

# Evaluate the flake for the Linux systems we build, without building the
# package derivations themselves. This catches broken inputs, packages,
# overlays, devShells and NixOS modules before a change can land on master.
for system in x86_64-linux aarch64-linux; do
  echo "::group::Evaluating flake for ${system}"
  nix flake check --no-build --no-write-lock-file --system "${system}"
  echo "::endgroup::"
done

# trigger test
