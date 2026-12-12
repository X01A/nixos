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
    rev = "2d295e46fd8ee39626edcc83a421506b8fe08e0b";
    sha256 = "sha256-iA4rSBxJTV8TKVoMwtxle6nWQp5k7f+CQjvTNoiWGMw=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
