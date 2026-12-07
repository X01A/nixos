{ stdenv, fetchgit }:

stdenv.mkDerivation rec {
  pname = "mmdb-ipip";
  version = "202612070854-unstable-2026-12-07";
  src = fetchgit {
    url = "https://github.com/alecthw/mmdb_china_ip_list.git";
    rev = "afa5d0ffa87fe04eabddee57e0d5e172ba49d894";
    fetchSubmodules = true;
    deepClone = false;
    leaveDotGit = false;
    sha256 = "sha256-ai3L0JhIjL8MeGIagtrLTrFg/CbBcZPWYMgjNZ4LuOY=";
  };
  installPhase = ''
    install -m 755 Country.mmdb $out
  '';
}
