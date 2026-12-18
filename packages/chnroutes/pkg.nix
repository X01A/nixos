{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-18";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "880f6ecc4f59bb53a5a257212a2075fc0c2e1c9a";
    sha256 = "sha256-YTCvS8OQ+DntB6QPjDagPC6P7f05od34cOaRU0zflwM=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
