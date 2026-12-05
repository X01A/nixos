{ stdenvNoCC, fetchFromGitHub }:

stdenvNoCC.mkDerivation rec {
  pname = "yacd-meta";
  version = "0.8.0-unstable-2026-12-04";

  src = fetchFromGitHub {
    owner = "MetaCubeX";
    repo = "Yacd-meta";
    rev = "b25bb07f9dfb992c091b860a7a922bee237c54f9";
    fetchSubmodules = true;
    sha256 = "sha256-c7Qa35TGoRY/h4qymnB2bCVPP2xLOcv1BT6XmtdsdSs=";
  };

  installPhase = ''
    cp -r $src $out
  '';
}
