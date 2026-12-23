# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=hatchling
PYTHON_COMPAT=( python3_{12..15} )

inherit distutils-r1

DESCRIPTION="OS-agnostic, system-level binary package manager and ecosystem"
HOMEPAGE="
	https://conda.org/
	https://github.com/conda/conda/
"
SRC_URI="https://github.com/conda/conda/archive/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"
IUSE="+user"
# The suite creates environments from online channels.
RESTRICT="test"

# conda-rattler-solver is the default solver and a hard dependency since
# 26.10; conda-libmamba-solver became an optional plugin and is not packaged.
RDEPEND="
	dev-vcs/git
	$(python_gen_cond_dep '
		>=dev-python/archspec-0.2.3[${PYTHON_USEDEP}]
		>=dev-python/boltons-23.0.0[${PYTHON_USEDEP}]
		dev-python/certifi[${PYTHON_USEDEP}]
		dev-python/charset-normalizer[${PYTHON_USEDEP}]
		>=dev-python/conda-package-handling-2.2.0[${PYTHON_USEDEP}]
		>=dev-python/conda-rattler-solver-26.10.2[${PYTHON_USEDEP}]
		>=dev-python/distro-1.5.0[${PYTHON_USEDEP}]
		>=dev-python/frozendict-2.4.2[${PYTHON_USEDEP}]
		>=dev-python/menuinst-2[${PYTHON_USEDEP}]
		>=dev-python/msgpack-1.1.1[${PYTHON_USEDEP}]
		>=dev-python/packaging-26.3[${PYTHON_USEDEP}]
		>=dev-python/platformdirs-3.10.0[${PYTHON_USEDEP}]
		>=dev-python/pluggy-1.6.0[${PYTHON_USEDEP}]
		>=dev-python/pycosat-0.6.3[${PYTHON_USEDEP}]
		>=dev-python/requests-2.28.0[${PYTHON_USEDEP}]
		>=dev-python/ruamel-yaml-0.11.14[${PYTHON_USEDEP}]
		<dev-python/ruamel-yaml-0.20[${PYTHON_USEDEP}]
		>=dev-python/setuptools-60.0.0[${PYTHON_USEDEP}]
		>=dev-python/tqdm-4[${PYTHON_USEDEP}]
		>=dev-python/truststore-0.8.0[${PYTHON_USEDEP}]
	')
	$(python_gen_cond_dep '
		>=dev-python/backports-zstd-1.3.0[${PYTHON_USEDEP}]
	' 3.12 3.13)
"
BDEPEND="
	$(python_gen_cond_dep '
		dev-python/hatch-vcs[${PYTHON_USEDEP}]
	')
"

export SETUPTOOLS_SCM_PRETEND_VERSION=${PV}

python_install() {
	distutils-r1_python_install
	# The main_pip entry point refuses every command but init and info until
	# "conda init" has edited the user's shell profile.
	sed -i 's/conda\.cli\.main_pip/conda.cli.main/' "${ED}"/usr/bin/conda || die
}

python_install_all() {
	distutils-r1_python_install_all

	cat "${FILESDIR}"/condarc.default > "${T}"/condarc || die
	if use user; then
		cat "${FILESDIR}"/condarc.user >> "${T}"/condarc || die
	fi
	insinto /etc/conda
	doins "${T}"/condarc
}

pkg_postinst() {
	elog "Run 'conda init <shell>' to set up bash, fish, powershell, tcsh, xonsh or zsh."
	elog "The base environment is managed by Portage: create environments with"
	elog "'conda create' instead of installing packages into base."
}
