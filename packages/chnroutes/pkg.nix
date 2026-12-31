{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-31";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "871ec653678a8a3a8272f8946c1e67503ec8097b";
    sha256 = "sha256-nqUPgjbOX15VQmeS9X2EYedpyJl3s4s/q5mHgjDMuZs=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
