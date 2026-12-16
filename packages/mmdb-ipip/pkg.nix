{ stdenv, fetchgit }:

stdenv.mkDerivation rec {
  pname = "mmdb-ipip";
  version = "202612141628-unstable-2026-12-16";
  src = fetchgit {
    url = "https://github.com/alecthw/mmdb_china_ip_list.git";
    rev = "353d493e6bdb91df7da18df07efe7ea7159b1837";
    fetchSubmodules = true;
    deepClone = false;
    leaveDotGit = false;
    sha256 = "sha256-BGbKlKZ9Ad/Lq10qZIh5t3tCrg7msCZAldiTpoa8jlM=";
  };
  installPhase = ''
    install -m 755 Country.mmdb $out
  '';
}
