{
  lib,
  buildGo127Module,
  fetchFromGitHub,
}:

# ping_exporter 1.3.1 raised its go.mod directive to `go 1.26.10`, newer than
# nixpkgs' default Go, and buildGoModule sets GOTOOLCHAIN=local so it cannot
# fetch a newer one itself. Build with a toolchain that satisfies the directive
# again; drop this back to buildGoModule once nixpkgs' Go catches up.
buildGo127Module rec {
  pname = "ping-exporter";
  version = "1.3.3";

  src = fetchFromGitHub {
    owner = "czerwonk";
    repo = "ping_exporter";
    # Upstream prefixed release tags with "v" starting in 1.2.0.
    rev = if lib.versionAtLeast version "1.2.0" then "v${version}" else version;
    hash = "sha256-iCFBPyi5qZa97kzCCmcruyybGWdvrzyn507WX80+juE=";
  };

  # 1.3.3 bumped the go.mod directive to `go 1.27.5`, which is newer than the
  # Go 1.27.4 shipped by the pinned nixpkgs. Relax the patch level; drop this
  # once nixpkgs' Go is at least 1.27.5.
  postPatch = ''
    substituteInPlace go.mod --replace-fail 'go 1.27.5' 'go 1.27.4'
  '';

  vendorHash = "sha256-CEDEYmnSBbPAOEsGGXz4BV19+0xAS0wOwkgbaN0qVhY=";

  meta = with lib; {
    description = "Prometheus exporter for ICMP echo requests";
    homepage = "https://github.com/czerwonk/ping_exporter";
    license = licenses.mit;
    maintainers = with maintainers; [ nudelsalat ];
  };
}
