{ stdenv, fetchgit }:

stdenv.mkDerivation rec {
  pname = "mmdb-ipip";
  version = "202612280645-unstable-2026-12-27";
  src = fetchgit {
    url = "https://github.com/alecthw/mmdb_china_ip_list.git";
    rev = "0a635b4cb2d893fb1b859dadb187f0061b3eb1bc";
    fetchSubmodules = true;
    deepClone = false;
    leaveDotGit = false;
    sha256 = "sha256-yIWTv9rP4h2TQJMeGKQR+4/xwF5NxDOiBYPT0vVPCOU=";
  };
  installPhase = ''
    install -m 755 Country.mmdb $out
  '';
}
