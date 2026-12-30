{ stdenv, fetchgit }:

stdenv.mkDerivation rec {
  pname = "mmdb-ipip";
  version = "202612280645-unstable-2026-12-30";
  src = fetchgit {
    url = "https://github.com/alecthw/mmdb_china_ip_list.git";
    rev = "358cd1a2718463c6fa40865368ffbd3eedb4745c";
    fetchSubmodules = true;
    deepClone = false;
    leaveDotGit = false;
    sha256 = "sha256-tTzJ0JvvB1V4ywpwCfRZKmhAy3B2RlrhY8ALaE5a5kk=";
  };
  installPhase = ''
    install -m 755 Country.mmdb $out
  '';
}
