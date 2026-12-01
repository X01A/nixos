{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-01";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "a7b0bffd249818effdd39c9caffadacf286a886d";
    sha256 = "sha256-wYp4nRgyVjb0g7b9BCpn4Vtb7TXw1H7bGDDoRXrsApo=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
