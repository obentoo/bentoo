# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# GNOME 51 mirror ahead of ::gentoo; drop each tag below when ::gentoo reaches this version

EAPI=8

# BENTOO-DIVERGENCE: KEYWORDS - ~amd64 only: a bump past ::gentoo is no longer a mirror, so it follows the overlay baseline (amd64, x86-64-v3).
inherit font gnome.org meson

DESCRIPTION="The typefaces for GNOME"
HOMEPAGE="https://gitlab.gnome.org/GNOME/adwaita-fonts"

LICENSE="OFL-1.1"
SLOT="0"

KEYWORDS="~amd64"

# This ebuild does not install any binaries
RESTRICT="binchecks strip"

# Font eclass settings
FONT_SUFFIX="ttf"

src_configure() {
	local emesonargs=(
		-Ddatadir="${EPREFIX}/usr/share"
	)
	meson_src_configure
}
