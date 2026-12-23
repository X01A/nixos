{ stdenvNoCC, fetchFromGitHub }:

stdenvNoCC.mkDerivation rec {
  pname = "yacd-meta";
  version = "0.9.0-unstable-2026-12-22";

  src = fetchFromGitHub {
    owner = "MetaCubeX";
    repo = "Yacd-meta";
    rev = "4ca0ede71deccdcf1d7db8a668e8280d5c0f297d";
    fetchSubmodules = true;
    sha256 = "sha256-cLqiRWlrQljl6FjfIG8Ht9Fxf7JmOrY+uhdxxHI6WPo=";
  };

  installPhase = ''
    cp -r $src $out
  '';
}
