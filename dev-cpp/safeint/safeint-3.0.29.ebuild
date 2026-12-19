# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="A class library for C++ that manages integer overflows"
HOMEPAGE="https://github.com/dcleblanc/SafeInt"
SRC_URI="https://github.com/dcleblanc/SafeInt/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"

S="${WORKDIR}/SafeInt-${PV}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="test"
RESTRICT="!test? ( test )"

PATCHES=(
	"${FILESDIR}/${PN}-3.0.28a-strip-O3.patch"
)

src_configure() {
	local mycmakeargs=(
		-DSAFEINT_BUILD_TESTING=$(usex test)
	)
	# The C++98 probe names its source twice and breaks the Ninja generator (and
	# current libstdc++ rejects C++98 anyway).  The clang tests hand clang-only
	# flags to ${CC}, so they fail whenever clang is merely installed.
	use test && mycmakeargs+=(
		-DSAFEINT_GCC_HAS_CPP98=OFF
		-DCLANG_PLUS_PLUS=
	)

	cmake_src_configure
}
