{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-20";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "31caee0c6a3cc0424a7a9c606fd0691aba6e30b8";
    sha256 = "sha256-vUZmJpg9H7kzBak4SXq342EYeZeGMf6tj0RS72xGSj4=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
