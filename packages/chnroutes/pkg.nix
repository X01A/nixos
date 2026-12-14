{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-14";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "edf2e93756ac87ce2310f1f399f23f4030a5b635";
    sha256 = "sha256-d1Z+msTjViJQcCgEe0ZsDVXPKexwAxtFuYjDOkwt/EU=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
