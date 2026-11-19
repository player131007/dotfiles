{
  lib,
  stdenv,
  fetchFromGitHub,

  cmake,
  git,
  lld,
  ninja,
  pkg-config,

  capstone,
  curl,
  fontconfig,
  gamemode,
  gtk4,
  libadwaita,
  elfutils,
  libglvnd,
  libplacebo,
  libpng,
  libsoup_3,
  libsecret,
  utf8proc,
  libyaml,
  minizip,
  nlohmann_json,
  openssl,
  sdl3,
  sdl3-ttf,
  vulkan-loader,
  webkitgtk_6_0,
  zlib,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "mocktail";
  version = "1.0.5-unstable-2026-12-05";

  src = fetchFromGitHub {
    owner = "komaruworld";
    repo = "mocktail";
    rev = "8423a4c43c4cfdce14510408c77b5239ebc49417";
    fetchSubmodules = true;
    hash = "sha256-E9p06o9VhBS98FVHGtvdGyGWaYNwMV/IU722ezfEJjw=";
  };

  nativeBuildInputs = [
    cmake
    git
    lld
    ninja
    pkg-config
  ];

  buildInputs = [
    capstone
    curl
    fontconfig
    gamemode
    gtk4
    libadwaita
    elfutils
    libplacebo
    libpng
    libsoup_3
    utf8proc
    libyaml
    libsecret
    minizip
    nlohmann_json
    openssl
    sdl3
    sdl3-ttf
    webkitgtk_6_0
    vulkan-loader
    libglvnd
    zlib
  ];

  cmakeFlags = [
    (lib.strings.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
    (lib.strings.cmakeFeature "MOCKTAIL_DEFAULT_COMPATIBILITY_MANIFEST" "${placeholder "out"}/share/mocktail/metadata/roblox_compatibility.json")
    (lib.strings.cmakeFeature "MOCKTAIL_DEFAULT_SIGNING_TRUST_MANIFEST" "${placeholder "out"}/share/mocktail/metadata/roblox_signing_certificates.json")
    (lib.strings.cmakeBool "MOCKTAIL_BUILD_FREEBSD_SOCKET_HELPER" false)
    (lib.strings.cmakeBool "BUILD_TESTING" false)
  ];

  preBuild = ''
    export NIX_LDFLAGS="''${NIX_LDFLAGS} -L${libglvnd}/lib -lGLESv2"
  '';

  postInstall = ''
    install -Dm644 ${finalAttrs.src}/LICENSE "$out/share/licenses/${finalAttrs.pname}/LICENSE"
  '';

  meta = with lib; {
    description = "Android x86-64 Roblox compatibility runtime for Linux";
    homepage = "https://github.com/komaruworld/mocktail";
    license = licenses.asl20;
    platforms = platforms.unix;
    mainProgram = "mocktail";
  };
})
