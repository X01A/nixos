{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-19";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "e4fd56efa16a5e1cdc9410fce74a76bc0ac39fb6";
    sha256 = "sha256-hY87npZus5G+ll2CCnShZCItXZPTht85nynhJ8KTb6I=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
