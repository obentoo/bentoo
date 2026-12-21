# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# GNOME 51 mirror ahead of ::gentoo; drop each tag below when ::gentoo reaches this version

EAPI=8

# BENTOO-DIVERGENCE: KEYWORDS - ~amd64 only: a bump past ::gentoo is no longer a mirror, so it follows the overlay baseline (amd64, x86-64-v3).
inherit gnome.org gnome2-utils meson xdg

DESCRIPTION="Collection of GSettings schemas for GNOME desktop"
HOMEPAGE="https://gitlab.gnome.org/GNOME/gsettings-desktop-schemas"

LICENSE="LGPL-2.1+"
SLOT="0"
KEYWORDS="~amd64"
IUSE="+introspection"

BDEPEND="
	introspection? ( >=dev-libs/gobject-introspection-1.82.0-r2:= )
	dev-util/glib-utils
	>=sys-devel/gettext-0.19.8
	virtual/pkgconfig
"

PATCHES=(
	# Use generic sans and monospace aliases
	"${FILESDIR}"/49.0-default-fonts.patch
)

src_configure() {
	local emesonargs=(
		$(meson_use introspection)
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
