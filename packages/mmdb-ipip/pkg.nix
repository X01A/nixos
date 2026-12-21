{ stdenv, fetchgit }:

stdenv.mkDerivation rec {
  pname = "mmdb-ipip";
  version = "202612210606-unstable-2026-12-20";
  src = fetchgit {
    url = "https://github.com/alecthw/mmdb_china_ip_list.git";
    rev = "36b265cadd126361d588a16fd233763726a206d1";
    fetchSubmodules = true;
    deepClone = false;
    leaveDotGit = false;
    sha256 = "sha256-/yx0OQHZUa3gZUV55L6W3VerBk6ciddV4gKCKJWPzzg=";
  };
  installPhase = ''
    install -m 755 Country.mmdb $out
  '';
}
