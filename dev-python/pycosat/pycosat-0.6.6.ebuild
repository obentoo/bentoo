# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 pypi

DESCRIPTION="Python bindings to the PicoSAT SAT solver"
HOMEPAGE="
	https://github.com/conda/pycosat/
	https://pypi.org/project/pycosat/
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

EPYTEST_PLUGINS=()
distutils_enable_tests pytest

src_prepare() {
	distutils-r1_src_prepare
	# Do not install the test module into site-packages.
	sed -i -e '/py_modules=/d' setup.py || die
}

python_test() {
	epytest test_pycosat.py
}
