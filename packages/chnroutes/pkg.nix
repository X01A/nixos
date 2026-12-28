{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-28";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "329f8dc0926562f058922c9f2989348c62e91a8d";
    sha256 = "sha256-t3h5y37SLTWwQUe5rjiPGacUgZRiJ6CwFdBrtG4tpuA=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
