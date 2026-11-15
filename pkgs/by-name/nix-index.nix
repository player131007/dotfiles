{
  lib,
  rustPlatform,
  fetchFromGitHub,
  pkg-config,
  openssl,
  sqlite,
  zstd,
}:

rustPlatform.buildRustPackage {
  pname = "nix-index";
  version = "0-unstable-2026-11-15";

  src = fetchFromGitHub {
    owner = "player131007";
    repo = "nix-index";
    rev = "a4d47945ffee857e6afcf8c4aa752116437f8ed1";
    hash = "sha256-x5uOWff2zKWhAkUIGqXgmZP+vQ62poQNvdjwOb37YXs=";
  };

  cargoHash = "sha256-aPHy/pb0kS60d/H7yxRf6T9RBWjaJYEmT2DwqBwsOKM=";

  strictDeps = true;
  __structuredAttrs = true;

  nativeBuildInputs = [
    pkg-config
  ];
  buildInputs = [
    openssl
    sqlite
    zstd
  ];

  meta = {
    description = "Files database for nixpkgs";
    license = [ lib.licenses.bsd3 ];
  };
}
