{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-13";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "f1572529501951eac59639c33306d96ff605ea6e";
    sha256 = "sha256-jCgBlT9lQiUp0qLPTw3fYhTEgAJUSa4YCbM/D+Y3PM4=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
