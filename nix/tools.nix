{ stdenvNoCC, fetchurl, nodejs-slim }:
rec {
  node = stdenvNoCC.mkDerivation {
    pname = "paperlight-node";
    version = "24.23.0";
    src = fetchurl {
      url = "https://nodejs.org/dist/v24.23.0/node-v24.23.0-darwin-arm64.tar.gz";
      sha256 = "fceeebf57c1f4f18aa6aa92114e60e3a55fa8a31210fffac52a2886b24a957c6";
    };
    installPhase = ''
      mkdir -p "$out"
      cp -R bin include lib share "$out/"
    '';
    dontFixup = true;
  };

  pnpm = stdenvNoCC.mkDerivation {
    pname = "paperlight-pnpm";
    passthru = { inherit nodejs-slim; };
    version = "12.26.0";
    src = fetchurl {
      url = "https://registry.npmjs.org/@pnpm/exe.darwin-arm64/-/exe.darwin-arm64-12.26.0.tgz";
      hash = "sha512-pk0zRMEYZUf63PSn9sc9IQ8tLixHRpAGem34qyKAYtTKELcbufQ2X271MlS6EJbGiciFC21Wea3h3wWBra1vHQ==";
    };
    installPhase = ''
      mkdir -p "$out/bin"
      install -m755 pnpm "$out/bin/pnpm"
    '';
    dontFixup = true;
  };
}
