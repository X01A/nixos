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
    rev = "b85468ec731bec1754d2fd7fb16aeceba36de761";
    sha256 = "sha256-bXniZ0+B8A9eqI1PM420tKo3l4FKsZLUnuM6Jgemncc=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
