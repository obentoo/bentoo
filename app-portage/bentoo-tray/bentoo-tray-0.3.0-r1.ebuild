# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module desktop optfeature systemd xdg

DESCRIPTION="Tray icon and desktop notifications for bentoo overlay notices"
HOMEPAGE="https://github.com/obentoo/bentoolkit"
# bentoo-tray is the second binary of the bentoolkit repository and carries a
# version of its own (internal/tray/version/VERSION); BENTOOLKIT_PV is the
# bentoolkit release that ships this tray version. It shares
# app-portage/bentoolkit's distfile rather than fetching the same tag twice.
BENTOOLKIT_PV="0.44.0"
SRC_URI="https://github.com/obentoo/bentoolkit/archive/refs/tags/v${BENTOOLKIT_PV}.tar.gz -> bentoolkit-${BENTOOLKIT_PV}.tar.gz"
# The release's vendor tarball (the tag's `go mod vendor`) unpacks into the
# same ${S}, so the build needs no network access.
SRC_URI+=" https://github.com/obentoo/bentoolkit/releases/download/v${BENTOOLKIT_PV}/bentoolkit-${BENTOOLKIT_PV}-vendor.tar.xz"
S="${WORKDIR}/bentoolkit-${BENTOOLKIT_PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
# The languages the release translates, as L10N names; po/ spells them with
# an underscore (pt-BR -> po/pt_BR.po).
L10N_LOCALES=( es pt-BR ru zh-CN )
IUSE="systemd ${L10N_LOCALES[*]/#/l10n_}"

# Everything else it talks to is a D-Bus service of the desktop session (the
# notification server, the StatusNotifierHost, the OpenURI portal, and
# NetworkManager, which is optional), spoken by godbus in pure Go -- no library
# to link. The installed-package list (/var/db/pkg) and the news unread file
# (/var/lib/gentoo/news) come from Portage itself. xdg-open is the fallback
# when the portal is missing or fails (internal/desktop/portal/portal.go).
RDEPEND="x11-misc/xdg-utils"
# go.mod declares go 1.27.0 with toolchain go1.27.4, but the Go that builds
# this package decides the standard library it links: 1.27.4 carries six known
# vulnerabilities the tray reaches (GO-2026-7038, -7049, -7051 and -7052 among
# them), fixed in 1.27.5.
BDEPEND=">=dev-lang/go-1.27.5"
# msgfmt compiles the catalogs of the enabled languages.
BDEPEND+="
	l10n_es? ( sys-devel/gettext )
	l10n_pt-BR? ( sys-devel/gettext )
	l10n_ru? ( sys-devel/gettext )
	l10n_zh-CN? ( sys-devel/gettext )
"

src_prepare() {
	default
	# The binary reports the embedded VERSION, not ${PV}: refuse a pairing in
	# which the package and the tray would claim different versions.
	local tray_pv
	tray_pv=$(<internal/tray/version/VERSION) || die
	[[ ${tray_pv} == "${PV}" ]] ||
		die "bentoolkit ${BENTOOLKIT_PV} ships bentoo-tray ${tray_pv}, not ${PV}"
}

src_compile() {
	local version_pkg="github.com/obentoo/bentoolkit/internal/common/version"
	local build_date=$(date -u '+%Y-%m-%d_%H:%M:%S')
	# The tray's own version is embedded from VERSION; this is the bentoolkit
	# release that --version prints on its second line.
	local ldflags="-X ${version_pkg}.Version=${BENTOOLKIT_PV}"
	ldflags+=" -X ${version_pkg}.Commit=release"
	ldflags+=" -X ${version_pkg}.BuildDate=${build_date}"
	ldflags+=" -X github.com/obentoo/bentoolkit/internal/common/i18n.LocaleDir=${EPREFIX}/usr/share/locale"

	# Upstream builds the tray pure Go: its D-Bus client needs no C library.
	CGO_ENABLED=0 ego build -ldflags "${ldflags}" -o bentoo-tray ./cmd/bentoo-tray

	# The tray's catalog: bentoo's messages under the tray's own name, so this
	# package and app-portage/bentoolkit never install the same file.
	local l po
	for l in "${L10N_LOCALES[@]}"; do
		use "l10n_${l}" || continue
		po=${l/-/_}
		mkdir -p "locale/${po}/LC_MESSAGES" || die
		msgfmt --check -o "locale/${po}/LC_MESSAGES/bentoo-tray.mo" "po/${po}.po" ||
			die "msgfmt failed for po/${po}.po"
	done
}

src_install() {
	dobin bentoo-tray
	if [[ -d locale ]]; then
		insinto /usr/share
		doins -r locale
	fi
	domenu misc/tray/bentoo-tray.desktop
	local icon
	for icon in bentoo-tray bentoo-tray-unread bentoo-tray-critical; do
		doicon -s scalable misc/tray/icons/${icon}.svg
	done

	# A *user* unit: the tray needs the session bus of a logged-in desktop.
	if use systemd; then
		sed "s|@BINDIR@|${EPREFIX}/usr/bin|g" misc/tray/bentoo-tray.service.in \
			> "${T}"/bentoo-tray.service || die
		systemd_douserunit "${T}"/bentoo-tray.service
	fi

	# Same scope for hosts without systemd; never gated on USE=systemd.
	exeinto /etc/user/init.d
	newexe "${FILESDIR}"/bentoo-tray.initd bentoo-tray

	dodoc docs/tray.md
}

pkg_postinst() {
	xdg_pkg_postinst

	elog "bentoo-tray shows the bentoo overlay's notices and unread news items"
	elog "for packages installed from ::bentoo. Start it from inside your desktop"
	elog "session, with one of:"
	elog "  cp /usr/share/applications/bentoo-tray.desktop ~/.config/autostart/"
	if use systemd; then
		elog "  systemctl --user enable --now bentoo-tray.service"
	fi
	elog "  rc-service --user bentoo-tray start   (OpenRC)"
	elog
	elog "Settings live in the tray: section of ~/.config/bentoo/config.yaml;"
	elog "see /usr/share/doc/${PF}/tray.md*."
	elog
	elog "GNOME has no tray of its own: install and enable"
	elog "gnome-shell-extension-appindicator to see the icon. Notifications work"
	elog "without it. KDE Plasma shows the icon natively."

	optfeature "applicable GLSA alerts" app-portage/gentoolkit
	optfeature "failing-drive (SMART) alerts" "sys-fs/udisks[smart] sys-libs/libblockdev[smart]"
	optfeature "network down/back alerts" net-misc/networkmanager
}
