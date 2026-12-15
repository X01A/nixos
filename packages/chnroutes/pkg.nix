{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-15";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "6f2bec4b35ee77e420fa45d854c2e3c06e5fd8ea";
    sha256 = "sha256-qNS543ojNupMpiGlN7gVTl7ttuhrRWnxfXJUBo66eJk=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
