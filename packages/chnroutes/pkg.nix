{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-29";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "107d411cb64ee53dd83e5b19a09ecc349401d1e0";
    sha256 = "sha256-yOa6xOayib/Pu2NAAwxDRGUkROSh0yWFlUNr6pDdCnc=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
