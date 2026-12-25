{ stdenv, fetchgit }:

stdenv.mkDerivation rec {
  pname = "mmdb-ipip";
  version = "202612210606-unstable-2026-12-24";
  src = fetchgit {
    url = "https://github.com/alecthw/mmdb_china_ip_list.git";
    rev = "296cdfc70165952bbcb549e96686f4a433d83879";
    fetchSubmodules = true;
    deepClone = false;
    leaveDotGit = false;
    sha256 = "sha256-uiU+LPLus5RQ6o4zKZ0VG2C+KBJ5dbq5jyH5QEehqhg=";
  };
  installPhase = ''
    install -m 755 Country.mmdb $out
  '';
}
