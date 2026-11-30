{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-11-30";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "d77968c3fac7f16ed7ebde2a57cbceaf2e805b37";
    sha256 = "sha256-MP1lIsdMQTHmoeo4zM+/7cpXMkBeokUTER7se74TzLo=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
