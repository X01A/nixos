{ stdenv, fetchgit }:

stdenv.mkDerivation rec {
  pname = "mmdb-ipip";
  version = "202612210606-unstable-2026-12-22";
  src = fetchgit {
    url = "https://github.com/alecthw/mmdb_china_ip_list.git";
    rev = "766902bc79e96084a89016c0fc24601c62c02ab9";
    fetchSubmodules = true;
    deepClone = false;
    leaveDotGit = false;
    sha256 = "sha256-4P91tZU1goEFgt9brkz2t64rUIC7O5W5Ihfp0v4IBG8=";
  };
  installPhase = ''
    install -m 755 Country.mmdb $out
  '';
}
