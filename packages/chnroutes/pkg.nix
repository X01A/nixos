{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-07";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "a429d5454b08c7afd9c85dafab32755e198fb714";
    sha256 = "sha256-Q0I58FmiV/lDIY26hgWeMzeuAvTEM4MHQIPQpJqVl/w=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
