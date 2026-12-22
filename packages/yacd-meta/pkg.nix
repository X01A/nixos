{ stdenvNoCC, fetchFromGitHub }:

stdenvNoCC.mkDerivation rec {
  pname = "yacd-meta";
  version = "0.9.0-unstable-2026-12-22";

  src = fetchFromGitHub {
    owner = "MetaCubeX";
    repo = "Yacd-meta";
    rev = "5cbf7cb2021d146aa04114af10825194ee3a3cfe";
    fetchSubmodules = true;
    sha256 = "sha256-2EicQdIfH38pIPsC/gNtWiMpU8lyXxOMCVnNLtasuzs=";
  };

  installPhase = ''
    cp -r $src $out
  '';
}
