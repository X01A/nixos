{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-22";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "8b9b98733268d2ad03741f30d04a47a69534ddd3";
    sha256 = "sha256-tTmK66AuHWc5+nTigXzff83sT6ZJriSlDInAM+v1zeg=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
