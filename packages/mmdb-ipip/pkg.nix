{ stdenv, fetchgit }:

stdenv.mkDerivation rec {
  pname = "mmdb-ipip";
  version = "202612141628-unstable-2026-12-17";
  src = fetchgit {
    url = "https://github.com/alecthw/mmdb_china_ip_list.git";
    rev = "60d03e9326dc0512f880780071d4c5af5d3056b9";
    fetchSubmodules = true;
    deepClone = false;
    leaveDotGit = false;
    sha256 = "sha256-EyHWjGAu5mhQqq9BOtR/XGjjtgOYnpumTlNde1ifvpU=";
  };
  installPhase = ''
    install -m 755 Country.mmdb $out
  '';
}
