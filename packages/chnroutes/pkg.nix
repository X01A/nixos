{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2027-01-01";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "f06b0e990152d7beafc04b98aff1c83db794e140";
    sha256 = "sha256-qiKYBG811VKQdWOQ3mscxr7lumaB68WvtSKdZlsrsjI=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
