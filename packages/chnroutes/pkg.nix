{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-15";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "038288ab66e7751d9f3d7922a8db5079c4fabea3";
    sha256 = "sha256-Grcqh1S7D+8XyqM9VaCpSuUqwxw/OK0hS6XXKfriFv0=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
