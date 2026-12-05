{ stdenv, fetchgit }:

stdenv.mkDerivation rec {
  pname = "mmdb-ipip";
  version = "202611300902-unstable-2026-12-04";
  src = fetchgit {
    url = "https://github.com/alecthw/mmdb_china_ip_list.git";
    rev = "08270e215cfd07006eec546fa9a76352f7889da8";
    fetchSubmodules = true;
    deepClone = false;
    leaveDotGit = false;
    sha256 = "sha256-d1m1x4TveZHM8+xmVRM9N6bj7JdK6JxRheSRGOaliqI=";
  };
  installPhase = ''
    install -m 755 Country.mmdb $out
  '';
}
