# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# Based on ::gentoo's libnvme-1.16.2 ebuild, bumped ahead of ::gentoo to 1.17
# with python3_15 added to PYTHON_COMPAT and KEYWORDS reduced to ~amd64; no
# other change. Drop this copy once ::gentoo ships >=1.17 listing python3_15.
# BENTOO-DIVERGENCE: KEYWORDS - ~amd64 only: a bump past ::gentoo is no longer a mirror, so it follows the overlay baseline (amd64, x86-64-v3).
# BENTOO-DIVERGENCE: IUSE - python3_15 added to PYTHON_COMPAT, nothing else.
# BENTOO-DIVERGENCE: REQUIRED_USE - python3_15 added to PYTHON_COMPAT, nothing else.
# BENTOO-DIVERGENCE: DEPEND - python3_15 added to PYTHON_COMPAT, nothing else.
# BENTOO-DIVERGENCE: RDEPEND - python3_15 added to PYTHON_COMPAT, nothing else.
# BENTOO-DIVERGENCE: BDEPEND - python3_15 added to PYTHON_COMPAT, nothing else.
PYTHON_COMPAT=( python3_{11..15} )
DISTUTILS_OPTIONAL=1
DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=meson-python
inherit distutils-r1 meson

DESCRIPTION="C Library for NVM Express on Linux"
HOMEPAGE="https://github.com/linux-nvme/libnvme"
SRC_URI="https://github.com/linux-nvme/libnvme/archive/refs/tags/v${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="LGPL-2.1+"
SLOT="0/1"
KEYWORDS="~amd64"
IUSE="dbus examples io-uring +json keyutils python ssl test"
RESTRICT="!test? ( test )"

REQUIRED_USE="
	python? ( ${PYTHON_REQUIRED_USE} )
"

DEPEND="
	json? ( dev-libs/json-c:= )
	keyutils? ( sys-apps/keyutils:= )
	dbus? ( sys-apps/dbus:= )
	python? ( ${PYTHON_DEPS} )
	ssl? ( >=dev-libs/openssl-1.1:= )
	io-uring? ( sys-libs/liburing:= )
"
RDEPEND="
	${DEPEND}
"
BDEPEND="
	python? (
		${DISTUTILS_DEPS}
		dev-lang/swig
		dev-python/meson-python[${PYTHON_USEDEP}]
	)
"

distutils_enable_tests unittest

src_prepare() {
	default
	use python && distutils-r1_src_prepare
}

src_configure() {
	local emesonargs=(
		-Dpython=disabled
		$(meson_use test tests)
		$(meson_use examples)
		$(meson_feature json json-c)
		$(meson_feature dbus libdbus)
		$(meson_feature keyutils)
		$(meson_feature ssl openssl)
		$(meson_feature io-uring liburing)
	)
	meson_src_configure
	use python && distutils-r1_src_configure
}

python_compile() {
	local emesonargs=(
		-Dpython=enabled
	)
	meson_src_configure --reconfigure
	distutils-r1_python_compile
}

src_compile() {
	meson_src_compile

	use python && distutils-r1_src_compile
}

src_test() {
	meson_src_test
	use python && distutils-r1_src_test
}

python_test() {
	local -A test_args=(
		["test-nbft.py"]="--filename=${S}/libnvme/tests/NBFT"
	)
	pushd "${BUILD_DIR}" >/dev/null || die
	local testfile
	for testfile in "${S}"/libnvme/tests/*.py; do
		PYTHONPATH="${BUILD_DIR}" "${EPYTHON}" "${testfile}" \
			${test_args[${testfile##*/}]} \
			|| die "test ${testfile##*/} failed with ${EPYTHON}"
	done
	popd >/dev/null || die
}

src_install() {
	meson_src_install
	use python && distutils-r1_src_install
}
