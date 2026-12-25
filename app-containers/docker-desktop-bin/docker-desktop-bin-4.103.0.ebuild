# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit chromium-2 desktop fcaps linux-info optfeature pax-utils systemd unpacker xdg

# Every release lives under its own build number; the unnumbered URL is a
# moving alias and therefore unusable as a distfile. Both values come from the
# same line of the release notes (version="..." build_path="/<BUILD_ID>/").
BUILD_ID="249122"
MY_PN="${PN%-bin}"

DESCRIPTION="Docker engine, Kubernetes and dashboard running in a lightweight VM"
HOMEPAGE="https://www.docker.com/products/docker-desktop/ https://docs.docker.com/desktop/"
SRC_URI="
	https://desktop.docker.com/linux/main/amd64/${BUILD_ID}/${MY_PN}-amd64.deb
		-> ${P}-amd64.deb
"
S="${WORKDIR}"

# The application is under the Docker Subscription Service Agreement
# (resources/LICENSE.rtf). The rest covers what it bundles: Electron, the CLI
# plugins and the guest's Linux kernel.
LICENSE="all-rights-reserved Apache-2.0 BSD GPL-2 MIT"
SLOT="0"
KEYWORDS="-* ~amd64"
IUSE="apparmor systemd"
RESTRICT="bindist mirror strip"

# From the .deb Depends, minus libseccomp and libcap-ng: they were for
# virtiofsd, which is now a static binary. qemu is the default VM engine, pass
# the only credential store it supports, shadow provides newuidmap/newgidmap.
RDEPEND="
	>=app-accessibility/at-spi2-core-2.46.0:2
	app-admin/pass
	app-containers/docker-cli
	app-emulation/qemu[qemu_softmmu_targets_x86_64]
	dev-libs/expat
	dev-libs/glib:2
	dev-libs/nspr
	dev-libs/nss
	media-libs/alsa-lib
	media-libs/mesa[gbm(+)]
	net-print/cups
	sys-apps/dbus
	sys-apps/shadow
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
	apparmor? ( sys-apps/apparmor )
"

QA_PREBUILT="*"

# What upstream's postinst sets: publish ports below 1024, raise rlimits.
FILECAPS=(
	cap_net_bind_service,cap_sys_resource=ep opt/docker-desktop/bin/com.docker.backend
)

pkg_pretend() {
	chromium_suid_sandbox_check_kernel_config
}

pkg_setup() {
	local CONFIG_CHECK="~KVM"
	local ERROR_KVM="CONFIG_KVM is required: Docker Desktop runs its engine in a KVM guest"
	linux-info_pkg_setup
}

src_install() {
	# The backend, the unit and the .desktop entries hardcode /opt/docker-desktop
	# and /usr/lib/docker/cli-plugins, so both keep upstream's location. ::gentoo
	# installs its plugins in /usr/libexec/docker, hence no file collision.
	dodir /opt
	cp -a "opt/${MY_PN}" "${ED}/opt/" || die
	fperms 4711 "/opt/${MY_PN}/chrome-sandbox"
	pax-mark m "${ED}/opt/${MY_PN}/Docker Desktop"
	dosym -r "/opt/${MY_PN}/bin/${MY_PN}" "/opt/bin/${MY_PN}"

	dobin usr/bin/docker-credential-desktop
	exeinto /usr/lib/docker/cli-plugins
	doexe usr/lib/docker/cli-plugins/docker-*

	domenu usr/share/applications/*.desktop

	if use apparmor; then
		insinto /etc/apparmor.d
		newins "opt/${MY_PN}/resources/apparmor-profile" "${MY_PN}"
	fi

	# A *user* unit: every user runs a VM of their own.
	use systemd && systemd_douserunit "usr/lib/systemd/user/${MY_PN}.service"

	# Same scope for hosts without systemd; never gated on USE=systemd.
	exeinto /etc/user/init.d
	newexe "${FILESDIR}/${MY_PN}.initd" "${MY_PN}"
}

pkg_postinst() {
	xdg_pkg_postinst
	fcaps_pkg_postinst

	elog "Docker Desktop needs, for each user that runs it:"
	elog "  - access to /dev/kvm:      gpasswd -a <user> kvm"
	elog "  - a range of subordinate IDs in /etc/subuid and /etc/subgid:"
	elog "      usermod --add-subuids 100000-165535 --add-subgids 100000-165535 <user>"
	elog "  - to sign in, an initialised password store: pass init <gpg-id>"
	elog
	elog "Its engine runs in a VM, apart from app-containers/docker: images and"
	elog "containers are not shared. Switch between the two with"
	elog "  docker context use desktop-linux | default"
	elog
	elog "While this package is installed, its docker compose and docker buildx"
	elog "take precedence over the ones from Portage."
	elog
	elog "For the bundled Kubernetes to be reachable by name, add to /etc/hosts:"
	elog "  127.0.0.1 kubernetes.docker.internal"
	elog
	elog "Commercial use in larger companies requires a paid subscription:"
	elog "  https://docs.docker.com/subscription/desktop-license/"

	optfeature "system tray icon" dev-libs/libayatana-appindicator
}
