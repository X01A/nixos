{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-06";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "c5fbe137a93426003abdd203d751d65ecc9e947d";
    sha256 = "sha256-USPxuOmvLAhddVevxphD6p7nm3ViA92RtkKixdevJFw=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
