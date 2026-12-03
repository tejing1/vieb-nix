{
  buildFHSEnv,
  fetchzip,
  stdenvNoCC,
  lib
}:
let
  sources = {
    x86_64-linux = {
      url = "https://github.com/castlabs/electron-releases/releases/download/v45.2.1%2Bwvcus/electron-v45.2.1+wvcus-linux-x64.zip";
      hash = "sha256-aExF9klOGaIXzKZXVLWdpaIkd2Gcrv5twor+cEK6fQ4=";
    };
    aarch64-linux = {
      url = "https://github.com/castlabs/electron-releases/releases/download/v45.2.1%2Bwvcus/electron-v45.2.1+wvcus-linux-arm64.zip";
      hash = "sha256-I8nTmAWxqOcIXsMr9qA2Rq3/Ap1A+YnArUCnLCjV9/o=";
    };
    x86_64-darwin = {
      url = "https://github.com/castlabs/electron-releases/releases/download/v45.2.1%2Bwvcus/electron-v45.2.1+wvcus-darwin-x64.zip";
      hash = "sha256-Joi7htMvFVmyJTaWVxeiLwtVPFsvuEpKMjvypXtW/TU=";
    };
    aarch64-darwin = {
      url = "https://github.com/castlabs/electron-releases/releases/download/v45.2.1%2Bwvcus/electron-v45.2.1+wvcus-darwin-arm64.zip";
      hash = "sha256-QXSsS6JODxOunvThPnKm5IA51xPPAgCTcuItedcks7I=";
    };
  };
  electron = fetchzip {
    inherit (sources.${stdenvNoCC.hostPlatform.system} or (throw "Unsported platform: ${stdenvNoCC.hostPlatform.system}")) url hash;
    stripRoot = false;
  };
in
buildFHSEnv {
  pname = "electron";
  version = "45.2.1";
  targetPkgs = pkgs: with pkgs; [
    # source: https://github.com/srbinov/sidra/blob/main/nix/linux.nix
    alsa-lib
    at-spi2-atk
    at-spi2-core
    atk
    cairo
    cups
    dbus
    expat
    fontconfig
    freetype
    gcc-unwrapped.lib
    gdk-pixbuf
    glib
    gsettings-desktop-schemas
    gtk3
    libdrm
    libglvnd
    libnotify
    libX11
    libxcb
    libXcomposite
    libXdamage
    libXext
    libXfixes
    libxkbcommon
    libXrandr
    libxshmfence
    libgbm
    nspr
    nss
    pango
    pipewire
    vulkan-loader
    wayland
    systemd
    libpulseaudio
  ];
  runScript = "${electron}/electron";
  meta = {
    homepage = "https://github.com/castlabs/electron-releases";
    description = "Electron with castLabs DRM support";
    platfomrs = lib.platforms.unix;
    license = lib.licenses.mit;
    mainProgram = "electron";
  };
}
