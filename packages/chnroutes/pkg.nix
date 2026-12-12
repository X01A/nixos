{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-12";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "cc6c26984052a9115886e70850bbc8f0db8b2124";
    sha256 = "sha256-ZDV1ILulhcc9Zvua4Drtad7K8VDwFo30Z7wEl/qioh8=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
