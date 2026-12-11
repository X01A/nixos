{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-11";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "bb422a943feb0493d0b029bcb39bcad391a06099";
    sha256 = "sha256-/j9phoBvxMtgrJ8Qhy2RUyVmqpE/wXq4a4eTMfQlmMw=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
