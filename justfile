update-nixpkgs:
  nix flake lock --override-input nixpkgs github:NixOS/nixpkgs/$(curl -fsSL https://yet.nixoscn.org/l)
