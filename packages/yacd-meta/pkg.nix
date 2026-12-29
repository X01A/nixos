{ stdenvNoCC, fetchFromGitHub }:

stdenvNoCC.mkDerivation rec {
  pname = "yacd-meta";
  version = "0.9.0-unstable-2026-12-29";

  src = fetchFromGitHub {
    owner = "MetaCubeX";
    repo = "Yacd-meta";
    rev = "76b8e9befa244cb9a03575edc3b84e6f7e90b09f";
    fetchSubmodules = true;
    sha256 = "sha256-8+ikyOIlhCphDIw2r4QEmp9Dp34y33mbNZY5q1Gzumg=";
  };

  installPhase = ''
    cp -r $src $out
  '';
}
