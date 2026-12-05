{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-05";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "ee0c2548af2990d840ce6ab36e87e7f54b20857e";
    sha256 = "sha256-RKvq4bS8UGtuwuOYStjKzE26SlbkBGAOFlg7THJGmqU=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
