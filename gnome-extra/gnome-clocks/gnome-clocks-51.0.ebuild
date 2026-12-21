# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2
# GNOME 51 mirror ahead of ::gentoo; drop each tag below when ::gentoo reaches this version

EAPI=8

# BENTOO-DIVERGENCE: KEYWORDS - ~amd64 only: a bump past ::gentoo is no longer a mirror, so it follows the overlay baseline (amd64, x86-64-v3).
inherit gnome.org gnome2-utils meson vala xdg

DESCRIPTION="Clocks application for GNOME"
HOMEPAGE="https://apps.gnome.org/Clocks/"

LICENSE="GPL-2+"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-libs/glib-2.72:2
	>=gui-libs/gtk-4.15.3:4
	>=dev-libs/libgweather-4.2.0:4=
	gnome-base/gnome-desktop:4=
	>=sci-geosciences/geocode-glib-1:2
	>=dev-libs/icu-60.0
	>=app-misc/geoclue-2.4:2.0
	>=gui-libs/libadwaita-1.8_rc:1
"
DEPEND="${RDEPEND}"
BDEPEND="
	>=dev-build/meson-1.7
	dev-libs/libxml2:2
	dev-util/itstool
	virtual/pkgconfig
	$(vala_depend)
	>=sys-devel/gettext-0.19.8
	dev-util/desktop-file-utils
	dev-libs/appstream
	dev-libs/glib:2
	media-sound/vorbis-tools[flac]
	>=dev-libs/libgweather-4.2.0:4[vala]
	>=gui-libs/libadwaita-1.6_alpha:1[vala]
"

DOCS=( AUTHORS.md CONTRIBUTING.md README.md )

src_prepare() {
	default
	vala_setup
	xdg_environment_reset
}

src_configure() {
	local emesonargs=(
		-Dprofile=default
		-Ddocs=false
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
