{
  stdenv,
  fetchurl,
  autoPatchelfHook,
  buildPhase ? "",
  ...
}:

let
  version = "12.1.1";

  srcs = {
    x86_64-linux = {
      url = "https://releases.mattermost.com/${version}/mattermost-${version}-linux-amd64.tar.gz";
      hash = "sha256-AutAmlTWdf5wIn4IyNfehiBndszBVbztsrR0I1kg4i8=";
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
    srcs.${stdenv.system} or (throw "Unsupported system: ${stdenv.system}")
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
