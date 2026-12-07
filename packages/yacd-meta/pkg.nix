{ stdenvNoCC, fetchFromGitHub }:

stdenvNoCC.mkDerivation rec {
  pname = "yacd-meta";
  version = "0.8.0-unstable-2026-12-07";

  src = fetchFromGitHub {
    owner = "MetaCubeX";
    repo = "Yacd-meta";
    rev = "a849b770f4320e0180c35d7e5fab35369fbf7a2f";
    fetchSubmodules = true;
    sha256 = "sha256-mJogUasRdPlQy5jn6EN71Asz9MGnTAcwI4rwuYwSMGs=";
  };

  installPhase = ''
    cp -r $src $out
  '';
}
