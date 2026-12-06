# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake

DESCRIPTION="Header-only C++ library for compile-time (constexpr) math functions"
HOMEPAGE="https://github.com/kthohr/gcem"
SRC_URI="https://github.com/kthohr/gcem/archive/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="~amd64"

src_prepare() {
	# CMake 4 dropped compatibility with cmake_minimum_required < 3.5
	sed -i -e '/cmake_minimum_required/s/VERSION 3\.1\b/VERSION 3.10/' \
		CMakeLists.txt tests/CMakeLists.txt || die

	cmake_src_prepare
}

src_configure() {
	local mycmakeargs=(
		-DGCEM_BUILD_TESTS=OFF
		# Header-only: the CMake package config is arch-independent.
		-DGCEM_CMAKECONFIG_INSTALL_DIR="${EPREFIX}/usr/share/cmake/${PN}"
	)

	cmake_src_configure
}
