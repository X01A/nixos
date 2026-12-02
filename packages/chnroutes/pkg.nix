{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-02";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "f54236586ffd429b62d6661ce115dc0e0b20e050";
    sha256 = "sha256-bl/3lXLUDvtFZgZUYDwsRfd35oTdbQCMeK2bNb50rq8=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
