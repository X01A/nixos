{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-07";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "491c18b7fce4e13225f33f4ce6313e00e52f4bcc";
    sha256 = "sha256-fZ/4ArihyUPXK7IT8dzfPzzW8J4nPAeMJHjx6MTKdaU=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
