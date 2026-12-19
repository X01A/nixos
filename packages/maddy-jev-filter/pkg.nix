{
  lib,
  stdenv,
  fetchFromGitHub,
  ldc,
  python3,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "maddy-jev-filter";
  version = "0-unstable-2026-12-18";

  src = fetchFromGitHub {
    owner = "lesderid";
    repo = "maddy-jev-filter";
    rev = "5eea8ed0c2d85840cb764d1a4c757d9f9c9c560a";
    hash = "sha256-Js0HoJ5cdYcpZZtQg/4njuUaUSbCtjj25N9v8CDdnwY=";
  };

  nativeBuildInputs = [ ldc ];
  nativeCheckInputs = [ python3 ];

  # The filter names the commit it came from in every header it adds, by
  # reading VERSION from the directory the source tree had at compile time
  # and falling back to `git describe` there. The build directory is gone at
  # runtime, so aim the lookup at the installed tree, where installPhase
  # writes the same VERSION file.
  postPatch = ''
    substituteInPlace jevfilter/util.d --replace-fail \
      'auto root = dirName(dirName(__FILE_FULL_PATH__));' \
      'auto root = "${placeholder "out"}/share/maddy-jev-filter";'
  '';

  buildPhase = ''
    runHook preBuild
    ldc2 -O -release -I. -od="$TMPDIR/obj" -of=maddy-jev-filter maddy-jev-filter.d jevfilter/*.d
    runHook postBuild
  '';

  doCheck = true;
  checkPhase = ''
    runHook preCheck
    # run.sh runs the unit tests through rdmd, which needs a matching dmd;
    # ldc2 runs them itself with -run.
    substituteInPlace test/run.sh --replace-fail \
      'rdmd -unittest --main -I.' 'ldc2 -unittest --main -I. -run'
    FILTER=$PWD/maddy-jev-filter bash test/run.sh
    runHook postCheck
  '';

  installPhase = ''
    runHook preInstall
    install -Dm755 maddy-jev-filter $out/bin/maddy-jev-filter
    install -Dm644 jev-filter.example.json $out/share/maddy-jev-filter/jev-filter.example.json
    printf '%s\n' "${finalAttrs.version}" > $out/share/maddy-jev-filter/VERSION
    runHook postInstall
  '';

  meta = with lib; {
    description = "Sort maddy mail into IMAP folders with TypeSafe's Jev";
    homepage = "https://github.com/lesderid/maddy-jev-filter";
    license = licenses.mit;
    maintainers = with maintainers; [ indexyz ];
    mainProgram = "maddy-jev-filter";
    platforms = platforms.linux;
  };
})
