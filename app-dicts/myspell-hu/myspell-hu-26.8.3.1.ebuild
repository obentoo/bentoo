# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# Version tracks the LibreOffice langpack this dictionary is extracted from:
# PV == LO_VER, so `bentoo overlay autoupdate` can follow the upstream source.
# The "libreoffice26.8" paths use the LO series (major.minor); if upstream moves
# to a new series, bump those paths accordingly.
#
# _pre would mark a LibreOffice pre-release line and is stripped here, exactly as
# app-office/libreoffice does with MY_PV: upstream's archive path always carries
# the bare version. 26.8 carries no marker since 26.8.0 was released in week 35 of
# 2026; the strip stays for whichever line is next in RC.
LO_VER="${PV/_pre/}"

MYSPELL_DICT=(
	"opt/libreoffice26.8/share/extensions/dict-hu/hu_HU.aff"
	"opt/libreoffice26.8/share/extensions/dict-hu/hu_HU.dic"
)

MYSPELL_HYPH=(
	"opt/libreoffice26.8/share/extensions/dict-hu/hyph_hu_HU.dic"
)

MYSPELL_THES=(
	"opt/libreoffice26.8/share/extensions/dict-hu/th_hu_HU_v2.dat"
	"opt/libreoffice26.8/share/extensions/dict-hu/th_hu_HU_v2.idx"
)

# Upstream ships the dict RPM with an xz payload (PayloadIsXz), verified on the
# 26.8.0.2 langpack. Declaring "none" made the eclass advertise the wrong
# BDEPEND and triggered a QA notice at unpack time.
RPM_COMPRESS_TYPE="xz"

# BENTOO-DIVERGENCE: KEYWORDS - ~amd64 only: a bump past ::gentoo is no longer a mirror, so it follows the overlay baseline (amd64, x86-64-v3).
inherit rpm myspell-r2

DESCRIPTION="Hungarian dictionaries for myspell/hunspell"
HOMEPAGE="http://magyarispell.sourceforge.net/"
# old/ is the only permanent location, but it 302-redirects by region and a single
# broken mirror then fails the fetch (tdf.c3sl.ufpr.br 404'd this file on
# 2026-11-28). While the release is current, stable/ carries the same bytes under
# the X.Y.Z name (SHA512 checked against the Manifest), so it is a fallback renamed
# to the same distfile; ftp.fau.de is listed directly so one redirector outage is
# not enough to break the fetch either.
LO_BASE="$(ver_cut 1-3 "${LO_VER}")"
LO_DIST="LibreOffice_${LO_VER}_Linux_x86-64_rpm_langpack_hu.tar.gz"
LO_STABLE="stable/${LO_BASE}/rpm/x86_64/LibreOffice_${LO_BASE}_Linux_x86-64_rpm_langpack_hu.tar.gz"
SRC_URI="
	https://downloadarchive.documentfoundation.org/libreoffice/old/${LO_VER}/rpm/x86_64/${LO_DIST}
	https://download.documentfoundation.org/libreoffice/${LO_STABLE} -> ${LO_DIST}
	https://ftp.fau.de/tdf/libreoffice/${LO_STABLE} -> ${LO_DIST}
"

LICENSE="GPL-3 GPL-2 LGPL-2.1 MPL-1.1"
SLOT="0"
KEYWORDS="~amd64"
IUSE=""

src_unpack() {
	myspell-r2_src_unpack

	# The trailing -N is upstream's RPM release (respin) counter, not part of the
	# LibreOffice version: the same LO_VER has shipped as -1 and as -2. Glob it
	# instead of hardcoding, or every respin breaks src_unpack.
	local rpms=(
		./LibreOffice_${LO_VER}_Linux_x86-64_rpm_langpack_hu/RPMS/libreoffice26.8-dict-hu-${LO_VER}-*.x86_64.rpm
	)
	[[ -f ${rpms[0]} ]] ||
		die "no dict-hu RPM matched under LibreOffice_${LO_VER}_Linux_x86-64_rpm_langpack_hu/RPMS/"

	rpm_unpack "${rpms[0]}"
}
