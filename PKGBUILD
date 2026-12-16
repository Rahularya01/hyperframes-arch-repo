# Maintainer: Rahul Arya <aryarahul819@gmail.com>
pkgname=hyperframes-studio-bin
pkgver=0.1.0+b1759
pkgrel=1
pkgdesc="HyperFrames Studio desktop app - AI video editor (binary release)"
arch=('x86_64')
url="https://hyperframes.studio"
license=('LicenseRef-proprietary')
depends=(
  'alsa-lib'
  'at-spi2-core'
  'bubblewrap'
  'cairo'
  'libcups'
  'dbus'
  'expat'
  'fontconfig'
  'freetype2'
  'gdk-pixbuf2'
  'glib2'
  'gtk3'
  'hicolor-icon-theme'
  'libdrm'
  'mesa'
  'libnotify'
  'libpulse'
  'libsecret'
  'libx11'
  'libxcb'
  'libxcomposite'
  'libxdamage'
  'libxext'
  'libxfixes'
  'libxkbcommon'
  'libxrandr'
  'libxrender'
  'libxshmfence'
  'libxss'
  'libxtst'
  'nspr'
  'nss'
  'pango'
  'xdg-utils'
)
optdepends=(
  'libayatana-appindicator: system tray icon'
  'apparmor: confinement profile'
)
provides=("hyperframes-studio=${pkgver}")
conflicts=('hyperframes-studio')
options=(!strip !debug)

_build=1759
# Upstream metadata (versioned build URLs and sha256):
# https://static.heygen.ai/hyperframes-oss/desktop/latest.json
source_x86_64=("HyperFrames-amd64-b${_build}.deb::https://static.heygen.ai/hyperframes-oss/desktop/HyperFrames-amd64-b${_build}.deb")
sha256sums_x86_64=('68b477d2bc1aad4fd6cace0d7fb9040ca2983d5d2a095e5abc3208035f642546')

package() {
  bsdtar -xf "${srcdir}/HyperFrames-amd64-b${_build}.deb" -C "${srcdir}" data.tar.xz
  tar -xJf "${srcdir}/data.tar.xz" -C "${pkgdir}" --no-same-owner

  # Use the desktop ID as the desktop file name so it matches StartupWMClass
  # and the registered x-scheme-handler MIME associations.
  mv "${pkgdir}/usr/share/applications/dev.hyperframes.desktop.desktop" \
     "${pkgdir}/usr/share/applications/dev.hyperframes.desktop"

  # The AppImage/Deb build does not auto-update; package updates come from the AUR.

  # Install the AppArmor profile for users who run AppArmor.
  install -dm755 "${pkgdir}/usr/share/apparmor/extra-profiles"
  if [[ -f "${pkgdir}/opt/hyperframes/apparmor.d/hyperframes" ]]; then
    install -Dm644 "${pkgdir}/opt/hyperframes/apparmor.d/hyperframes" \
      "${pkgdir}/usr/share/apparmor/extra-profiles/hyperframes"
    rm -rf "${pkgdir}/opt/hyperframes/apparmor.d"
  fi
}
