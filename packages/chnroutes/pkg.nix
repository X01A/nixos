{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-24";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "a95219e0b7776beaad9530389b508b8aa60d1c91";
    sha256 = "sha256-spA+lz9+HSHFwBvbaXr6vcpxmIbksQyLHU+LHVuntuE=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
