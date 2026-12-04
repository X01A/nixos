{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-04";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "693585454135f6bca30c08915285cd7861068c04";
    sha256 = "sha256-8PApEKzX6yD6wGvn/nOOslwvfr+ILboFqUhomGJfzz0=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
