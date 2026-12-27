# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=9

# Mirrored from ::gentoo only to declare dev-build/autoconf-archive: src_prepare
# removes the bundled ax_cxx_compile_stdcxx.m4 and relies on the installed one.
# Without it configure stops, and app-office/libreoffice cannot be installed.
# Drop this copy once ::gentoo declares it.
# BENTOO-DIVERGENCE: BDEPEND - dev-build/autoconf-archive added, nothing else.
inherit autotools

DESCRIPTION="Library parsing QuarkXpress documents"
HOMEPAGE="https://wiki.documentfoundation.org/DLP/Libraries/libqxp"
SRC_URI="https://dev-www.libreoffice.org/src/${PN}/${P}.tar.xz"

LICENSE="MPL-2.0"
SLOT="0"
KEYWORDS="amd64 ~arm arm64 ~loong ppc ppc64 ~riscv x86"
IUSE="debug doc test tools"
RESTRICT="!test? ( test )"

RDEPEND="
	dev-libs/icu:=
	dev-libs/librevenge
"
DEPEND="${RDEPEND}
	dev-libs/boost
	test? ( dev-util/cppunit )
"
BDEPEND="
	dev-build/autoconf-archive
	virtual/pkgconfig
	doc? ( app-text/doxygen )
"

src_prepare() {
	default

	# old bundled version
	rm m4/ax_cxx_compile_stdcxx.m4 || die

	eautoreconf
}

src_configure() {
	local myeconfargs=(
		--disable-weffc
		$(use_enable debug)
		$(use_with doc docs)
		$(use_enable test tests)
		$(use_enable tools)
	)
	econf "${myeconfargs[@]}"
}

src_install() {
	default
	find "${D}" -name '*.la' -type f -delete || die
}
