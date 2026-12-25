{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-25";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "b25428ed2bd251ad4bb5223c742ac10ac605f108";
    sha256 = "sha256-ND5mtLdwzAhfDRUgvIQpd2UX6tA1rrpv6BqWUPpsk2I=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
