{ stdenvNoCC, fetchFromGitHub }:

stdenvNoCC.mkDerivation rec {
  pname = "yacd-meta";
  version = "0.8.0-unstable-2026-12-07";

  src = fetchFromGitHub {
    owner = "MetaCubeX";
    repo = "Yacd-meta";
    rev = "228e8f33f4ebd0a5364cdf83dc34381c8cb59505";
    fetchSubmodules = true;
    sha256 = "sha256-zuyYLGKsrBhPpPuCsKZhY9750+LBOo0izMZKJClQT8Q=";
  };

  installPhase = ''
    cp -r $src $out
  '';
}
