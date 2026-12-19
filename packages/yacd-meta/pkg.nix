{ stdenvNoCC, fetchFromGitHub }:

stdenvNoCC.mkDerivation rec {
  pname = "yacd-meta";
  version = "0.9.0-unstable-2026-12-18";

  src = fetchFromGitHub {
    owner = "MetaCubeX";
    repo = "Yacd-meta";
    rev = "bb3e67021893ed91362770c43f8aa812429aa384";
    fetchSubmodules = true;
    sha256 = "sha256-6HWTCE1xYGsQQmTYFPp06DhsiWJQ3qNry+r2rMrq/m4=";
  };

  installPhase = ''
    cp -r $src $out
  '';
}
