{ stdenvNoCC, fetchFromGitHub }:

stdenvNoCC.mkDerivation rec {
  pname = "yacd-meta";
  version = "0.10.0-unstable-2027-01-02";

  src = fetchFromGitHub {
    owner = "MetaCubeX";
    repo = "Yacd-meta";
    rev = "bc3ffa2e3aa7aff99083e8eebf142d4cb33f0140";
    fetchSubmodules = true;
    sha256 = "sha256-hKvT4drvGD4XQzqrOkcBH+4zYtjiYsd64T+c8DXuabo=";
  };

  installPhase = ''
    cp -r $src $out
  '';
}
