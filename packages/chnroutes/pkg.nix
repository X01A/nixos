{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2027-01-02";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "4c98803c662545029b656e3b19ac5d5abd3c5416";
    sha256 = "sha256-PkcmEwvgDWux89OCW1M8Q0TPm+UQcHmPDE7nai68sGY=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
