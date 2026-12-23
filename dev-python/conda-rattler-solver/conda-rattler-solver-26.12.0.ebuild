# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=hatchling
PYPI_VERIFY_REPO=https://github.com/conda/conda-rattler-solver
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1 pypi

DESCRIPTION="Rust-based dependency solver for conda"
HOMEPAGE="
	https://github.com/conda/conda-rattler-solver/
	https://pypi.org/project/conda-rattler-solver/
"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"
# The suite runs conda, which depends on this package, against online channels.
RESTRICT="test"

# conda itself is not listed: it is the host of this plugin and pulls it in.
RDEPEND="
	>=dev-python/py-rattler-0.29.0[${PYTHON_USEDEP}]
	<dev-python/py-rattler-0.31.0[${PYTHON_USEDEP}]
"
BDEPEND="
	dev-python/hatch-vcs[${PYTHON_USEDEP}]
"
