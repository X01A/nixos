{ stdenv, fetchgit }:

stdenv.mkDerivation rec {
  pname = "mmdb-ipip";
  version = "202611300902-unstable-2026-12-02";
  src = fetchgit {
    url = "https://github.com/alecthw/mmdb_china_ip_list.git";
    rev = "af6e2ee5a16052aa7b8a19f27cd1343aa42b660b";
    fetchSubmodules = true;
    deepClone = false;
    leaveDotGit = false;
    sha256 = "sha256-ajrsxCwe1t6LQU+nq6Pb094geAYmUXgg/4QcdWXR6hM=";
  };
  installPhase = ''
    install -m 755 Country.mmdb $out
  '';
}
