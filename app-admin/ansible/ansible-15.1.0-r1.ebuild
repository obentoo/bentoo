# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517="setuptools"
# BENTOO-DIVERGENCE: IUSE - PYTHON_COMPAT is python3_{13..15}: python3_15 added, python3_12 dropped (upstream requires Python >=3.13).
# BENTOO-DIVERGENCE: REQUIRED_USE - PYTHON_COMPAT is python3_{13..15}: python3_15 added, python3_12 dropped (upstream requires Python >=3.13).
PYTHON_COMPAT=( python3_{13..15} )

inherit distutils-r1 pypi

DESCRIPTION="Model-driven deployment, config management, and command execution framework"
HOMEPAGE="
	https://www.redhat.com/en/ansible-collaborative
	https://github.com/ansible-community/ansible-build-data
"

LICENSE="GPL-3+"
SLOT="0"
# BENTOO-DIVERGENCE: KEYWORDS - ~amd64 only: 15.1.0 is a bump past ::gentoo's
# 14.3.1, not a mirror, so it follows the overlay baseline (amd64, x86-64-v3).
KEYWORDS="~amd64"
RESTRICT="test"

RDEPEND="
	>=app-admin/ansible-core-2.22.1
	<app-admin/ansible-core-2.23.0
"

python_compile() {
	local -x ANSIBLE_SKIP_CONFLICT_CHECK=1
	distutils-r1_python_compile
}

python_install() {
	local -x ANSIBLE_SKIP_CONFLICT_CHECK=1
	distutils-r1_python_install
}
