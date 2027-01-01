{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2027-01-01";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "352af25424bf0ec952b2bfa4123a674c4c45b672";
    sha256 = "sha256-1gzN7MrmVeaEgmhP9UlTQZNa0ODK5KrFqzxuVVziLa4=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
