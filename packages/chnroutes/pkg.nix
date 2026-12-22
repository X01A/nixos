{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-22";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "565df911a80d1a48a8787def19301a7c5db3116b";
    sha256 = "sha256-UavrUJT0kUu8Hxj445QAUgEmETVhO1d+Cg5n96dPHgw=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
