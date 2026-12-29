{
  stdenv,
  fetchurl,
  autoPatchelfHook,
  buildPhase ? "",
  ...
}:

let
  version = "12.2.1";

  srcs = {
    x86_64-linux = {
      url = "https://releases.mattermost.com/${version}/mattermost-${version}-linux-amd64.tar.gz";
      hash = "sha256-eE+4fRo7BKuv9GP9yae5zcQYMIgHNWH945IETTC3Xu0=";
    };
    aarch64-linux = {
      url = "https://releases.mattermost.com/${version}/mattermost-${version}-linux-arm64.tar.gz";
      hash = "sha256-DvRG87+D9RyDICs8GtMGZKIPYFMaStv9pIsEAsaalF8=";
    };
  };
in
stdenv.mkDerivation {
  pname = "mattermost-ent";
  inherit version;

  src = fetchurl (
    srcs.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}")
  );

  inherit buildPhase;

  nativeBuildInputs = [
    autoPatchelfHook
    stdenv.cc.cc.lib
  ];

  installPhase = ''
    cp -R . $out
  '';
}
