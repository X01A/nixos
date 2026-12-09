{ stdenv, fetchgit }:

stdenv.mkDerivation rec {
  pname = "mmdb-ipip";
  version = "202612070854-unstable-2026-12-09";
  src = fetchgit {
    url = "https://github.com/alecthw/mmdb_china_ip_list.git";
    rev = "a68be2b9315376fbb6c0ad408742045cee0005cf";
    fetchSubmodules = true;
    deepClone = false;
    leaveDotGit = false;
    sha256 = "sha256-AWTN/J0UkXXBBUViS+j2HZ3GQlsXtbzw4Lnw9yXJxk8=";
  };
  installPhase = ''
    install -m 755 Country.mmdb $out
  '';
}
