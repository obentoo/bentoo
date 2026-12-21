# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
# GNOME 51 mirror ahead of ::gentoo; drop each tag below when ::gentoo reaches this version
# BENTOO-DIVERGENCE: KEYWORDS - ~amd64 only: a bump past ::gentoo is no longer a mirror, so it follows the overlay baseline (amd64, x86-64-v3).
# BENTOO-DIVERGENCE: BDEPEND - 51.0 dropped catch2 and its unit_tests target

EAPI=8
inherit gnome.org gnome2-utils meson xdg

DESCRIPTION="The Gnome System Monitor"
HOMEPAGE="https://apps.gnome.org/SystemMonitor/"

LICENSE="GPL-2+"
SLOT="0"
KEYWORDS="~amd64"

IUSE="systemd"

RDEPEND="
	>=dev-cpp/glibmm-2.80:2.68
	>=dev-libs/glib-2.84.0:2
	>=gui-libs/gtk-4.17.5:4
	>=dev-cpp/gtkmm-4.17.5:4.0
	>=gnome-base/libgtop-2.41.2:2=
	>=gui-libs/libadwaita-1.8_alpha:1
	>=gnome-base/librsvg-2.46:2
	systemd? ( >=sys-apps/systemd-44:0= )
"
# eautoreconf requires gnome-base/gnome-common
DEPEND="${RDEPEND}"
BDEPEND="
	dev-util/glib-utils
	dev-util/itstool
	>=sys-devel/gettext-0.19.8
	virtual/pkgconfig
	>=sys-auth/polkit-0.114
" # polkit needed at buildtime for ITS rules of policy files, first available in 0.114

src_configure() {
	local emesonargs=(
		$(meson_use systemd)
		-Ddevelopment=false
	)
	meson_src_configure
}

pkg_postinst() {
	xdg_pkg_postinst
	gnome2_schemas_update
}

pkg_postrm() {
	xdg_pkg_postrm
	gnome2_schemas_update
}
