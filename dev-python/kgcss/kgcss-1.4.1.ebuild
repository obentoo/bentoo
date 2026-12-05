# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_EXT=1
DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{14..15} )

inherit distutils-r1 pypi

DESCRIPTION="Fast CSS tokenizer, parser, object model and selector engine with a C99 backend"
HOMEPAGE="
	https://github.com/kovidgoyal/kgcss/
	https://pypi.org/project/kgcss/
"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND="
	test? (
		dev-python/hypothesis[${PYTHON_USEDEP}]
		dev-python/lxml[${PYTHON_USEDEP}]
	)
"

EPYTEST_PLUGINS=( hypothesis )
EPYTEST_XDIST=1
# The csstools/stylelint oracle tests drive Node packages that are not in the
# sdist; they skip themselves when node or the package is missing.
distutils_enable_tests pytest

src_prepare() {
	distutils-r1_src_prepare
	# setup.py hardcodes -O3 after the user's CFLAGS; let CFLAGS decide.
	sed -i -e "s/args += \['-O3'\]/pass/" setup.py || die
}
