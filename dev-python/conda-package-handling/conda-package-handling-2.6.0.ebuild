# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=flit
PYPI_VERIFY_REPO=https://github.com/conda/conda-package-handling
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 pypi

DESCRIPTION="Create, extract and convert conda packages"
HOMEPAGE="
	https://github.com/conda/conda-package-handling/
	https://pypi.org/project/conda-package-handling/
"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	>=dev-python/conda-package-streaming-0.13.0[${PYTHON_USEDEP}]
	dev-python/requests[${PYTHON_USEDEP}]
	$(python_gen_cond_dep '
		>=dev-python/backports-zstd-1.1.0[${PYTHON_USEDEP}]
	' 3.12 3.13)
"

# The sdist carries no tests; the PyPI file is kept for its provenance check.
