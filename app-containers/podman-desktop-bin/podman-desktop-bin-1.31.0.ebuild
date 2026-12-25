# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CHROMIUM_LANGS="af am ar bg bn ca cs da de el en-GB es es-419 et fa fi fil fr gu
	he hi hr hu id it ja kn ko lt lv ml mr ms nb nl pl pt-BR pt-PT ro ru sk sl
	sr sv sw ta te th tr uk ur vi zh-CN zh-TW"

inherit chromium-2 desktop optfeature pax-utils xdg

MY_PN="${PN%-bin}"

DESCRIPTION="Graphical interface to manage containers, pods, images and Kubernetes"
HOMEPAGE="https://podman-desktop.io/ https://github.com/podman-desktop/podman-desktop"
# The Linux tarball ships neither an icon nor a .desktop entry: the icon comes
# from the same tag, the entry from files/.
SRC_URI="
	https://github.com/${MY_PN}/${MY_PN}/releases/download/v${PV}/${MY_PN}-${PV}-x64.tar.gz
		-> ${P}-amd64.tar.gz
	https://raw.githubusercontent.com/${MY_PN}/${MY_PN}/v${PV}/buildResources/icon.svg
		-> ${P}.svg
"
S="${WORKDIR}/${MY_PN}-${PV}-x64"

# Apache-2.0 is the application; the rest covers Electron and the bundled npm
# modules.
LICENSE="Apache-2.0 0BSD BSD ISC MIT PSF-2 Unlicense"
SLOT="0"
KEYWORDS="-* ~amd64"
RESTRICT="strip"

RDEPEND="
	>=app-accessibility/at-spi2-core-2.46.0:2
	app-containers/podman
	dev-libs/expat
	dev-libs/glib:2
	dev-libs/nspr
	dev-libs/nss
	media-libs/alsa-lib
	media-libs/mesa[gbm(+)]
	net-print/cups
	sys-apps/dbus
	virtual/libudev
	x11-libs/cairo
	x11-libs/gtk+:3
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

QA_PREBUILT="*"

pkg_pretend() {
	chromium_suid_sandbox_check_kernel_config
}

src_prepare() {
	default

	pushd locales >/dev/null || die
	chromium_remove_language_paks
	popd >/dev/null || die
}

src_install() {
	dodir "/opt/${MY_PN}"
	cp -a . "${ED}/opt/${MY_PN}/" || die
	fperms 4711 "/opt/${MY_PN}/chrome-sandbox"
	pax-mark m "${ED}/opt/${MY_PN}/${MY_PN}"
	dosym -r "/opt/${MY_PN}/${MY_PN}" "/opt/bin/${MY_PN}"

	# The app registers itself as the handler of podman-desktop: links under
	# this file name, so it must not change.
	domenu "${FILESDIR}/${MY_PN}.desktop"
	newicon -s scalable "${DISTDIR}/${P}.svg" "${MY_PN}.svg"
}

pkg_postinst() {
	xdg_pkg_postinst

	elog "Podman Desktop uses the rootless Podman API socket. It starts the service"
	elog "by itself while it runs; to have it always available, enable it with"
	elog "  systemctl --user enable --now podman.socket   (systemd)"
	elog "  rc-service --user podman start                (OpenRC)"
	elog
	elog "Anonymous usage data is sent to Red Hat unless it is turned off on the"
	elog "welcome page or later under Settings > Preferences."

	optfeature "storing registry credentials in a keyring" virtual/secret-service
	optfeature "running Compose files with 'podman compose'" app-containers/docker-compose app-containers/podman-compose
	optfeature "managing Kubernetes clusters" sys-cluster/kubectl
	optfeature "local Kubernetes clusters" sys-cluster/minikube
	optfeature "system tray icon" dev-libs/libayatana-appindicator
}
