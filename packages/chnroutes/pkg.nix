{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-27";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "8fb2c9adc8bba12c392f5d188594f25199921711";
    sha256 = "sha256-6mx0jT7kjHbK1NbnvywK8aGCh5GC7mdR8nHjiqRphYU=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
