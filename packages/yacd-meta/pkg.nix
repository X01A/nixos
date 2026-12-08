{ stdenvNoCC, fetchFromGitHub }:

stdenvNoCC.mkDerivation rec {
  pname = "yacd-meta";
  version = "0.9.0-unstable-2026-12-07";

  src = fetchFromGitHub {
    owner = "MetaCubeX";
    repo = "Yacd-meta";
    rev = "2d67ebfab3a8cd6cda6bd938366565d457f34768";
    fetchSubmodules = true;
    sha256 = "sha256-jCDnrtTPK7oejGx4Lv3OL9/A2bS3Mtipo/btuL7oQYg=";
  };

  installPhase = ''
    cp -r $src $out
  '';
}
