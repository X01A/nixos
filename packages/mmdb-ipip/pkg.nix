{ stdenv, fetchgit }:

stdenv.mkDerivation rec {
  pname = "mmdb-ipip";
  version = "202611300902-unstable-2026-11-30";
  src = fetchgit {
    url = "https://github.com/alecthw/mmdb_china_ip_list.git";
    rev = "62d6f5148f042d32d53ae5824c5d3ee55e117927";
    fetchSubmodules = true;
    deepClone = false;
    leaveDotGit = false;
    sha256 = "sha256-1tNorpRUDtBG1ADfq5Vlz5XrMDidhlmmiYcI7aU71V8=";
  };
  installPhase = ''
    install -m 755 Country.mmdb $out
  '';
}
