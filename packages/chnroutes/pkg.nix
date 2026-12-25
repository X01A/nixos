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
    rev = "89db42fc32ada9f4b13d86af4415097a592fe9cb";
    sha256 = "sha256-cQYZj3Cr5hMa6SJYXoNplKf0NH8KMoONTz9mhOepQfI=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
