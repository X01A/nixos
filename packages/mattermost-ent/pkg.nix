{
  stdenv,
  fetchurl,
  autoPatchelfHook,
  buildPhase ? "",
  ...
}:

let
  version = "12.2.0";

  srcs = {
    x86_64-linux = {
      url = "https://releases.mattermost.com/${version}/mattermost-${version}-linux-amd64.tar.gz";
      hash = "sha256-fpamAiLv2HGC5iXHy5vt2UWeGB8fp1y4nOgR8poGQP0=";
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
