# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8
GST_ORG_MODULE=gst-plugins-bad

# BENTOO-DIVERGENCE: KEYWORDS - ~amd64 only: a bump past ::gentoo is no longer a mirror, so it follows the overlay baseline (amd64, x86-64-v3).
inherit gstreamer-meson

DESCRIPTION="Ladspa elements for Gstreamer"
KEYWORDS="~amd64"

RDEPEND="
	>=media-libs/ladspa-sdk-1.13-r2[${MULTILIB_USEDEP}]
	media-libs/liblrdf[${MULTILIB_USEDEP}]
"
DEPEND="${RDEPEND}"
