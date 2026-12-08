{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-08";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "479c6b31a97840ebb87871f6626c344c4c93b1bb";
    sha256 = "sha256-vMbEG/MIyUmwmwgjkGW9M6jnmaHujUuflkTEzcejE0g=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
