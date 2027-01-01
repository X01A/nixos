{ stdenv, fetchgit }:

stdenv.mkDerivation rec {
  pname = "mmdb-ipip";
  version = "202612280645-unstable-2026-12-31";
  src = fetchgit {
    url = "https://github.com/alecthw/mmdb_china_ip_list.git";
    rev = "1c449e706f523067bbffecc244e8b3d04dfec8d5";
    fetchSubmodules = true;
    deepClone = false;
    leaveDotGit = false;
    sha256 = "sha256-BSj12OS40gHldYegJdnI6BYcsP4w8yNXhcRI7eHeC2A=";
  };
  installPhase = ''
    install -m 755 Country.mmdb $out
  '';
}
