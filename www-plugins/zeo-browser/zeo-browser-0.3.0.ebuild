# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Chrome/Chromium sidebar that shows and drives the Zeo agent thread"
HOMEPAGE="https://github.com/zeo-workspace/zeo-browser"
# The Chrome build is built reproducibly from the release tag (`npm ci && npm run
# build`). Since 0.3.0 the Firefox build is gone (operator, 2026-10-25): Chrome
# and Chromium only.
SRC_URI="https://github.com/zeo-workspace/zeo-browser/releases/download/v${PV}/zeo-browser-chrome-${PV}.zip"
S="${WORKDIR}"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND="app-arch/unzip"

src_install() {
	# Chrome installs no extension from a package, and a .crx would mean keeping a
	# signing key (ZEO-NEXT-PROPOSAL §6.60): the build goes in unpacked, to be loaded
	# once with "Load unpacked". The manifest carries the extension's public key, so
	# the loaded copy gets the fixed ID dhbddmompicnipfolmglmbnlpgglojid that
	# zeo-browser-host's native-messaging manifests allow.
	insinto /usr/share/zeo-browser/chrome
	doins -r background.js manifest.json picker.js sidebar
}

pkg_postinst() {
	elog "Load the extension once in Chrome or Chromium:"
	elog "  chrome://extensions -> Developer mode -> Load unpacked ->"
	elog "  ${EROOT}/usr/share/zeo-browser/chrome"
	elog "Chrome keeps loading it from there, so an update of this package is"
	elog "picked up by the extension's Reload button (or a browser restart)."
	elog "It reaches Zeo through the native-messaging host zeo-browser-host,"
	elog "which app-editors/zeo installs with USE browser-extension."
}
