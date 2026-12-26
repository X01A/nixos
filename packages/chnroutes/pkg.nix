{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-26";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "e81928a7b9432a312e0063527160b69dff7a09db";
    sha256 = "sha256-TAWUIFISj38Knghw9zgEl1PsFnyXStSIHKf4xqmkfK8=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
