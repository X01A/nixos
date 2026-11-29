{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-11-29";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "e08d1b15a9c648a4997555a27023c7e4995e46bb";
    sha256 = "sha256-aK/j5iDNmxSpbF1n7ED1sZenLgXlngn84YL+wpG5iFY=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
