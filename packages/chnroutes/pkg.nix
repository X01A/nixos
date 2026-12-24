{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-24";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "1f615dbf50d9557740f08cfe66c454adcd089688";
    sha256 = "sha256-hPi1BQHBUkBdZ2e0AXvw2KJpcoijDwj62QMfb2w/YvM=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
