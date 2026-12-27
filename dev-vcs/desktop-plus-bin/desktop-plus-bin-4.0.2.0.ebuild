# Copyright 2019-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CHROMIUM_LANGS="
	af am ar bg bn ca cs da de el en-GB es es-419 et fa fi fil fr gu he hi hr hu
	id it ja kn ko lt lv ml mr ms nb nl pl pt-BR pt-PT ro ru sk sl sr sv sw ta te
	th tr uk ur vi zh-CN zh-TW
"

inherit chromium-2 desktop unpacker xdg

# dev-vcs/github-desktop until 3.4.13, from the shiftkey/desktop fork that
# stopped in 2025. GitHub itself has no Linux build. The project was called
# github-desktop-plus and lived under pol-rivero/ before it moved here.
DESCRIPTION="Desktop Plus, a GitHub Desktop fork with extra features and Linux builds"
HOMEPAGE="https://desktop-plus.org/ https://github.com/desktop-plus/desktop-plus"
SRC_URI="
	amd64? (
		https://github.com/desktop-plus/desktop-plus/releases/download/v${PV}/DesktopPlus-v${PV}-linux-x86_64.deb
			-> ${P}-amd64.deb
	)
"
S="${WORKDIR}"

# The application, its npm modules, the Copilot SDK runtime (@github/copilot-sdk,
# not the proprietary Copilot CLI), git-lfs and git-credential-manager
LICENSE="MIT 0BSD Apache-2.0 BSD ISC"
# Bundled git, its CA list, and the licence and .gitignore templates
LICENSE+=" GPL-2 LGPL-2.1 MPL-2.0 CC-BY-3.0 CC0-1.0"
# From www-client/chromium for the bundled Electron runtime
LICENSE+=" Apache-2.0-with-LLVM-exceptions BSD-2 Base64 Boost-1.0 CC-BY-4.0 Clear-BSD FFT2D FTL"
LICENSE+=" IJG LGPL-2 MPL-1.1 Ms-PL PSF-2 SGI-B-2.0 SSLeay SunSoft Unicode-3.0"
LICENSE+=" Unicode-DFS-2015 Unlicense UoI-NCSA ZLIB libtiff openssl"
# From net-libs/nodejs
LICENSE+=" Apache-1.1 BlueOak-1.0.0"
SLOT="0"
KEYWORDS="-* ~amd64"
RESTRICT="strip"

# NEEDED of the main binary, the .node addons and the bundled git, plus what
# is loaded or run on demand: libnotify, and xdg-open for the browser sign-in.
RDEPEND="
	>=app-accessibility/at-spi2-core-2.46.0:2
	app-crypt/libsecret
	dev-libs/expat
	dev-libs/glib:2
	dev-libs/nspr
	dev-libs/nss
	media-libs/alsa-lib
	media-libs/fontconfig
	media-libs/mesa[gbm(+)]
	net-misc/curl
	net-print/cups
	sys-apps/dbus
	virtual/libudev
	virtual/zlib
	x11-libs/cairo
	x11-libs/gtk+:3
	x11-libs/libnotify
	x11-libs/libX11
	x11-libs/libxcb
	x11-libs/libXcomposite
	x11-libs/libXdamage
	x11-libs/libXext
	x11-libs/libXfixes
	x11-libs/libxkbcommon
	x11-libs/libXrandr
	x11-libs/pango
	x11-misc/xdg-utils
"

QA_PREBUILT="opt/desktop-plus/*"

pkg_pretend() {
	chromium_suid_sandbox_check_kernel_config
}

src_prepare() {
	default

	pushd usr/lib/desktop-plus/locales >/dev/null || die
	chromium_remove_language_paks
	popd >/dev/null || die

	# "GitHub" is not a registered desktop category
	sed -i '/^Categories=/s/GitHub/RevisionControl/' \
		usr/share/applications/desktop-plus.desktop || die
}

src_install() {
	# cp keeps the execute bits of the bundled git and of the helpers
	dodir /opt/desktop-plus
	cp -r usr/lib/desktop-plus/. "${ED}/opt/desktop-plus/" || die

	# Chromium's sandbox helper only works setuid root
	fperms 4711 /opt/desktop-plus/chrome-sandbox

	# The .deb creates both links in its postinst
	fperms +x /opt/desktop-plus/resources/app/static/desktop-plus-cli
	dosym -r /opt/desktop-plus/desktop-plus /usr/bin/desktop-plus
	dosym -r /opt/desktop-plus/resources/app/static/desktop-plus-cli /usr/bin/desktop-plus-cli

	domenu usr/share/applications/desktop-plus.desktop

	local size
	for size in 32 64 128 256 512 1024; do
		doicon -s "${size}" "usr/share/icons/hicolor/${size}x${size}/apps/gh-desktop-plus.png"
	done
}

pkg_postinst() {
	xdg_pkg_postinst

	local v
	for v in ${REPLACING_VERSIONS}; do
		if ver_test "${v}" -lt 4; then
			elog "GitHub Desktop is now Desktop Plus, a maintained fork: the command is"
			elog "'desktop-plus' and the menu entry has the new name too."
			elog "The first start copies ~/.config/GitHub Desktop (repositories, settings)"
			elog "to ~/.config/Desktop Plus and leaves the old directory in place."
			elog "Accounts must be signed in again: the new application looks for its"
			elog "tokens under another name in the keyring."
			break
		fi
	done

	elog "Signing in needs a running keyring service, such as gnome-keyring or KWallet."
}
