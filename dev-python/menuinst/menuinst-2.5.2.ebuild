# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1

DESCRIPTION="Cross-platform installation of desktop menu items for conda packages"
HOMEPAGE="https://github.com/conda/menuinst/"
# PyPI stopped at 1.0.0.
SRC_URI="https://github.com/conda/menuinst/archive/${PV}.tar.gz -> ${P}.gh.tar.gz"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"
# The suite installs menus through a conda environment.
RESTRICT="test"

RDEPEND="
	dev-python/tomli-w[${PYTHON_USEDEP}]
"
BDEPEND="
	dev-python/setuptools-scm[${PYTHON_USEDEP}]
"

export SETUPTOOLS_SCM_PRETEND_VERSION=${PV}
