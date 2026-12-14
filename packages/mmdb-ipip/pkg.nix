{ stdenv, fetchgit }:

stdenv.mkDerivation rec {
  pname = "mmdb-ipip";
  version = "202612141628-unstable-2026-12-14";
  src = fetchgit {
    url = "https://github.com/alecthw/mmdb_china_ip_list.git";
    rev = "34a7804965cf85935091c2aba154643ab4c674b2";
    fetchSubmodules = true;
    deepClone = false;
    leaveDotGit = false;
    sha256 = "sha256-OcB+bAUI/36p3HzDPqHHKlXH0NkSNI0z8vp0ZopFOPw=";
  };
  installPhase = ''
    install -m 755 Country.mmdb $out
  '';
}
