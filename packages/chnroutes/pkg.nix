{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-14";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "aaf137a708ff402fb86c029509d312d770265e81";
    sha256 = "sha256-C8MMowHpx27whFUYr+ENZnWa3nbzkg/24G0EAVyrpvk=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
