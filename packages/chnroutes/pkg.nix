{
  lib,
  stdenvNoCC,
  fetchFromGitHub,
  ...
}:

stdenvNoCC.mkDerivation rec {
  pname = "chnroutes2";
  version = "0-unstable-2026-12-21";

  src = fetchFromGitHub ({
    owner = "misakaio";
    repo = pname;
    rev = "1f63abc1f4633a69427b3aa1f1da781db88678a8";
    sha256 = "sha256-oOq65Sh/GauCoU/6GVJQ34k9ye+k2k48TaXcdRq2AQA=";
  });

  phases = [ "installPhase" ];

  installPhase = ''
    cat $src/chnroutes.txt | grep -v "^#" > $out
  '';
}
