{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-20";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "46904b9cfffc01c7c7364a388f5ad5ff6d1c8ebc";
    sha256 = "sha256-wPm1p8TWG+RVjNuYEE+dlN0zdK90SPNSypF0OL4kFdg=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
