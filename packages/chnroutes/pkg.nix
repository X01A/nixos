{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-26";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "811ba578d191ae72ada80943a81b07a32db49c62";
    sha256 = "sha256-u0V8xjoJ8GHLIJWHyCGLqL5VgotROaSOXgxzQjAL50M=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
