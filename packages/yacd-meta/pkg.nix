{ stdenvNoCC, fetchFromGitHub }:

stdenvNoCC.mkDerivation rec {
  pname = "yacd-meta";
  version = "0.10.0-unstable-2026-12-29";

  src = fetchFromGitHub {
    owner = "MetaCubeX";
    repo = "Yacd-meta";
    rev = "077a4185695446f7f6850c9add8b2d3d1814d379";
    fetchSubmodules = true;
    sha256 = "sha256-1X1hDnHlQhsozywTa4jWLVPYEFPC97qOHfa3ApGecdU=";
  };

  installPhase = ''
    cp -r $src $out
  '';
}
