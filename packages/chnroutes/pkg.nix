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
    rev = "e8f472ae352bb3973aaef8d4c82583229e647c26";
    sha256 = "sha256-5E3bnVPZdmDuVyqdYaRT287FDOTkQKlX2gMesmkwjnA=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
