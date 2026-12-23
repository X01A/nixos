{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-23";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "de08923094742a00f34124f6cd5f549cb590ce29";
    sha256 = "sha256-0m10ytZl0Bc47Bi4yfczWbLa9Kdnnvnu3W2i9Or1ghU=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
