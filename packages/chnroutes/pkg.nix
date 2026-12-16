{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-16";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "82ff280da55a5732b9c5567b70ba8597c4f2219d";
    sha256 = "sha256-RCEpDbfkqsjOTvjlUtPcyJTyHowgd8O+ochDoTtomuE=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
