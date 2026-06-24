# Maintainer: none

pkgname=dracut-ux390ua-kb
pkgdesc="Native Dracut systemd module to activate the ASUS ux390 keyboard backlight before LUKS decryption"
pkgver=1.0
pkgrel=2
license=('MIT')
arch=('any')
depends=('dracut' 'systemd')
install=dracut-asus-backlight.install
source=('module-setup.sh' 'asus-backlight.sh')
sha256sums=('SKIP' 'SKIP')

package() {
    install -d "${pkgdir}/usr/lib/dracut/modules.d/90asus-backlight"

    install -m 755 "${srcdir}/module-setup.sh" "${pkgdir}/usr/lib/dracut/modules.d/90asus-backlight/module-setup.sh"
    install -m 755 "${srcdir}/asus-backlight.sh" "${pkgdir}/usr/lib/dracut/modules.d/90asus-backlight/asus-backlight.sh"
}
