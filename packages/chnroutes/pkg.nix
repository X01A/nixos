{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2027-01-02";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "0176a67a204c9f4e271050d25fc59b5329594f4a";
    sha256 = "sha256-4e5aL3Nf0r343xAOOVeYFs+MoMT3sII8YNPUpXWyIyg=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
