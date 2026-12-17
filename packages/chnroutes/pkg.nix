{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-17";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "661a5ab781c0d3dde5ab803c242f5e3e6ced087f";
    sha256 = "sha256-lwTMAvc8h3ITPSXO4xDeuanPxPQ90dbaUygF9Sfj4Lg=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
