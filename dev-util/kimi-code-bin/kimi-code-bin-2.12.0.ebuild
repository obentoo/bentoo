# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Kimi Code CLI, Moonshot AI's terminal coding agent"
HOMEPAGE="https://github.com/MoonshotAI/kimi-code https://moonshotai.github.io/kimi-code/"
# One repository releases several products, each under a "<name>@<version>" tag:
# this is the CLI, not the desktop app (kimi-code-desktop@...).
KIMI_BASE="https://github.com/MoonshotAI/kimi-code/releases/download/%40moonshot-ai/kimi-code%40${PV}"
SRC_URI="
	amd64? (
		${KIMI_BASE}/kimi-code-linux-x64.tar.gz
			-> ${P}-amd64.tar.gz
	)
"
S="${WORKDIR}"

# MIT: kimi itself. The rest is the Node.js runtime it is embedded in.
LICENSE="MIT Apache-1.1 Apache-2.0 BlueOak-1.0.0 BSD BSD-2"
SLOT="0"
KEYWORDS="-* ~amd64"
# A Node.js single executable: the program is a blob appended to the runtime,
# and stripping the file breaks it.
RESTRICT="strip"

# Without rg and fd in PATH, kimi downloads its own copies to ~/.kimi-code/bin.
# The Python kimi-cli is the program this one replaces, with the same command.
RDEPEND="
	!dev-util/kimi-cli-bin
	sys-apps/fd
	sys-apps/ripgrep
"

QA_PREBUILT="opt/kimi-code-bin/kimi"

src_install() {
	exeinto /opt/kimi-code-bin
	doexe kimi

	# kimi replaces its own binary with newer releases by default. Portage owns
	# the file, so that is off unless the user sets the variable to 0.
	newbin - kimi <<-EOF
		#!/bin/sh
		: "\${KIMI_CODE_NO_AUTO_UPDATE:=1}"
		export KIMI_CODE_NO_AUTO_UPDATE
		exec "${EPREFIX}/opt/kimi-code-bin/kimi" "\$@"
	EOF
}

pkg_postinst() {
	elog "Sign in with 'kimi login'. 'kimi migrate' imports the settings and"
	elog "sessions of the old Python kimi-cli (dev-util/kimi-cli-bin)."
	elog "Updates come through Portage: the automatic update is disabled, and"
	elog "'kimi upgrade' must not be used on this copy."
}
