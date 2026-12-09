{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-09";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "1c63bdae81b7065b952c084bd98c5eb70af95015";
    sha256 = "sha256-wCcl0bwiQFY+xLAVS2+JI8y/QWdTdE1VB0iVgsJcV90=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
