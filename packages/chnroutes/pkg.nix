{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-27";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "9a653f4b7265e35d0783b7e1382054292596c173";
    sha256 = "sha256-gISwohQacBc+/+p4sPZhnw054FyK4kcZsUnzevKC2qg=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
