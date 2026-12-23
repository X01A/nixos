{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-23";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "4843db9602875f08099b0814423491262142a064";
    sha256 = "sha256-PJp3HdYLxMdbNCIM9klag9tAWQd1K0sBRf/4ZTCeUmg=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
