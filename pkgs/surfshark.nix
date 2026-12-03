{
  lib,
  stdenv,
  fetchurl,
  autoPatchelfHook,
  makeBinaryWrapper,
  dpkg,
  gjs,
  glib,
  nss,
  nspr,
  at-spi2-atk,
  cups,
  libdrm,
  gtk3,
  pango,
  cairo,
  libgbm,
  expat,
  libxkbcommon,
  alsa-lib,
  libnotify,
  libsecret,
  mesa,
  vulkan-loader,
  systemd,
  networkmanager,
  coreutils,
  procps,
  which,
  iputils,
  iproute2,
  iptables,
  nftables,
  openvpn,
  wireguard-tools,
  libx11,
  libxcb,
  libxcomposite,
  libxdamage,
  libxext,
  libxfixes,
  libxrandr,
  libxtst,
}:
let
  # Tools the GUI and the user daemon shell out to
  basePath = [
    coreutils
    procps
    which
    iputils
    systemd
  ];

  # The root daemon additionally sets up tunnels and firewall rules
  rootDaemonPath = basePath ++ [
    wireguard-tools
    openvpn
    iproute2
    iptables
    nftables
  ];

  # The daemons are gjs scripts that import NM via GObject introspection
  typelibPath = lib.makeSearchPath "lib/girepository-1.0" [
    networkmanager
    glib
  ];
  libPath = lib.makeLibraryPath [
    networkmanager
    glib
  ];

  wrapDaemon = name: path: ''
    wrapProgram "$resources/${name}.js" \
      --prefix GI_TYPELIB_PATH : ${typelibPath} \
      --prefix LD_LIBRARY_PATH : ${libPath} \
      --prefix PATH : ${lib.makeBinPath path}
  '';
in
stdenv.mkDerivation (finalAttrs: {
  pname = "surfshark";
  version = "3.15.2";

  src = fetchurl {
    url = "https://ocean.surfshark.com/debian/pool/main/s/surfshark_${finalAttrs.version}_amd64.deb";
    hash = "sha256-Eaws0u/tcz3WMjg2wU7K4Wuvt3z0B5Ljzum5giZp6vI=";
  };

  nativeBuildInputs = [
    autoPatchelfHook
    dpkg
    gjs # for patchShebangs on the daemon scripts
    makeBinaryWrapper
  ];

  buildInputs = [
    glib
    nss
    nspr
    at-spi2-atk
    cups
    libdrm
    gtk3
    pango
    cairo
    libgbm
    expat
    libxkbcommon
    alsa-lib
    libsecret # keytar.node
    mesa
    libx11
    libxcb
    libxcomposite
    libxdamage
    libxext
    libxfixes
    libxrandr
    libxtst
  ];

  # dlopen'd by Chromium, so autoPatchelf can't see them as NEEDED
  runtimeDependencies = [
    (lib.getLib systemd)
    libsecret
    libnotify
    vulkan-loader
  ];

  # Prebuilt musl variant of an extract-zip binding; never loaded on glibc
  autoPatchelfIgnoreMissingDeps = [ "libc.musl-x86_64.so.1" ];

  dontConfigure = true;
  dontBuild = true;
  dontMoveSystemdUserUnits = true;

  installPhase = ''
    runHook preInstall

    resources=$out/share/surfshark/resources/dist/resources

    mkdir -p $out/{bin,share/surfshark}

    # App bundle, desktop entry, icons, docs
    cp -r opt/Surfshark/. $out/share/surfshark/
    cp -r usr/share/. $out/share/

    # OpenVPN certs
    mkdir -p $out/etc/openvpn/client/surfshark
    cp -r etc/openvpn/client/surfshark/. $out/etc/openvpn/client/surfshark/

    # systemd units, installed straight into the locations NixOS scans
    install -Dm644 usr/lib/systemd/system/surfsharkd2.service \
      $out/lib/systemd/system/surfsharkd2.service
    install -Dm644 usr/lib/systemd/user/surfsharkd.service \
      $out/lib/systemd/user/surfsharkd.service
    substituteInPlace \
      $out/lib/systemd/system/surfsharkd2.service \
      $out/lib/systemd/user/surfsharkd.service \
      --replace-fail "/opt/Surfshark" "$out/share/surfshark"

    substituteInPlace $out/share/applications/surfshark.desktop \
      --replace-fail "Exec=/opt/Surfshark/surfshark" "Exec=$out/bin/surfshark"

    # Daemons: fix shebangs, then wrap with typelibs and tool PATH
    chmod +x $resources/surfsharkd*.js
    patchShebangs $resources
    ${wrapDaemon "surfsharkd" basePath}
    ${wrapDaemon "surfsharkd2" rootDaemonPath}

    # GUI
    makeBinaryWrapper $out/share/surfshark/surfshark $out/bin/surfshark \
      --add-flags "--no-sandbox --ozone-platform-hint=auto" \
      --prefix PATH : ${lib.makeBinPath basePath}

    runHook postInstall
  '';

  meta = {
    description = "Surfshark VPN client";
    homepage = "https://surfshark.com";
    downloadPage = "https://surfshark.com/download/linux";
    mainProgram = "surfshark";
    license = lib.licenses.unfree;
    platforms = [ "x86_64-linux" ];
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
  };
})
