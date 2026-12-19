# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=flit
PYPI_VERIFY_REPO=https://github.com/conda/conda-package-streaming
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 pypi

DESCRIPTION="Read and write .conda and .tar.bz2 packages as streams"
HOMEPAGE="
	https://github.com/conda/conda-package-streaming/
	https://pypi.org/project/conda-package-streaming/
"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"
# The suite imports conda, which depends on this package, and reads the
# packages of a conda installation.
RESTRICT="test"

RDEPEND="
	dev-python/requests[${PYTHON_USEDEP}]
	$(python_gen_cond_dep '
		dev-python/backports-zstd[${PYTHON_USEDEP}]
	' 3.12 3.13)
"
