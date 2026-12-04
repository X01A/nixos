{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-04";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "b760a7759fade4497013de306759b92203f0685b";
    sha256 = "sha256-vMrs2AZbETsNExmcMSagwmmYML05uDcrtowaFEks+tM=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
