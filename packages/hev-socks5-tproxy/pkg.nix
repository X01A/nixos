{ fetchFromGitHub, stdenv }:

stdenv.mkDerivation rec {
  pname = "hev-socks5-tproxy";
  version = "2.15.0";
  src = fetchFromGitHub ({
    owner = "heiher";
    repo = "hev-socks5-tproxy";
    rev = "${version}";
    fetchSubmodules = true;
    sha256 = "sha256-Waq+weV4YiC7J54Pe/Bf1FrV7Q9xCFG1oO97Wij+bfQ=";
  });

  makeFlags = [
    "INSTDIR=${placeholder "out"}"
  ];
}
