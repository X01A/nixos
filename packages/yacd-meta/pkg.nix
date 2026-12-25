{ stdenvNoCC, fetchFromGitHub }:

stdenvNoCC.mkDerivation rec {
  pname = "yacd-meta";
  version = "0.9.0-unstable-2026-12-25";

  src = fetchFromGitHub {
    owner = "MetaCubeX";
    repo = "Yacd-meta";
    rev = "19ca4bbc354257812ed0f1625e1ac7396cabc3c0";
    fetchSubmodules = true;
    sha256 = "sha256-+cRs7rJArUSsdXGCGRVydo0caKLPKzdFK9CtDNJ97mw=";
  };

  installPhase = ''
    cp -r $src $out
  '';
}
