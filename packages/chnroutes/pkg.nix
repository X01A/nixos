{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-10";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "48e05535663e4f5a61dd263869bded90aadfa0af";
    sha256 = "sha256-pRlk2iTB/DHg8RFbQd2t40y1mAm96z8BmZbLGF511O8=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
