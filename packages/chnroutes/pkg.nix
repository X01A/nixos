{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-02";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "3f43aa488ff1804428edbb0b4722ae2b6d34b392";
    sha256 = "sha256-JJqUx8/UjpZsQKr4UshANNqyJHPGz3k7WINeb+xcoZM=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
