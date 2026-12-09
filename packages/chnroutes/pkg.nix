{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-09";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "776e90762795b251d7b61d8a4b7c9fed9e815cf4";
    sha256 = "sha256-tXWj+X1xdAYwbW7ScKp7Qz24TmazgSi03ZLFEG6V+NI=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
