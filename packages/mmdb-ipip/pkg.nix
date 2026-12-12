{ stdenv, fetchgit }:

stdenv.mkDerivation rec {
  pname = "mmdb-ipip";
  version = "202612070854-unstable-2026-12-11";
  src = fetchgit {
    url = "https://github.com/alecthw/mmdb_china_ip_list.git";
    rev = "59293008af17ec7ee8e2b86556708f6b8b374f44";
    fetchSubmodules = true;
    deepClone = false;
    leaveDotGit = false;
    sha256 = "sha256-eW/owcoOSMEhy1WNHvHf2AQrUUMms43YF/Ntqld9zbw=";
  };
  installPhase = ''
    install -m 755 Country.mmdb $out
  '';
}
