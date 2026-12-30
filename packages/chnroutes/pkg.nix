{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-30";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "266513f412203545cdd43a2d65437179661f6d67";
    sha256 = "sha256-vX5cIsUaOy72jwxIufbEFX1GLfZz1PuDeGl4xCmTguU=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
