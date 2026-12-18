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
    rev = "cca3a46fa4b9f8d29ce64ae1ebbccec5861ff6b6";
    sha256 = "sha256-5UfyKKsDLW63bHSbo9qLzu6V0krIufpjpJqSGHWEfx4=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
