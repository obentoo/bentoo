# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# Terminal side of Grok Build, the product Cursor was renamed to; the desktop
# editor of the same product is app-editors/cursor.
DESCRIPTION="Grok Build (formerly Cursor) terminal coding agent, the grok command"
HOMEPAGE="https://grok.com/product/build https://github.com/xai-org/grok-build"
# The unified build: grok with its agent-host daemon embedded, the one upstream's
# installer ships since December 2026. The Rust source in xai-org/grok-build has
# no tags, trails the binary by months and does not contain the daemon. Both
# hosts serve the same object.
SRC_URI="
	amd64? (
		https://x.ai/cli/unified/agent-host-${PV}-linux-x86_64.zst
			-> ${P}-amd64.zst
		https://storage.googleapis.com/grok-build-public-artifacts/cli/unified/agent-host-${PV}-linux-x86_64.zst
			-> ${P}-amd64.zst
	)
"
S="${WORKDIR}"

# all-rights-reserved: the Cursor agent runtime inside the binary
# (@anysphere/agent-cli-runtime, cursorsandbox, crepectl), which states no
# licence. Apache-2.0: grok itself. The rest was read from the crates named in
# the binaries, from the unpacked Node.js, Deno and node modules, and from
# THIRD-PARTY-NOTICES in xai-org/grok-build (which picks MIT where it can).
LICENSE="
	all-rights-reserved
	0BSD Apache-1.1 Apache-2.0 Apache-2.0-with-LLVM-exceptions BlueOak-1.0.0
	Boost-1.0 BSD BSD-2 BZIP2 CC0-1.0 CDLA-Permissive-2.0 ISC MIT MPL-2.0
	OFL-1.1 Unicode-3.0 ZLIB
"
SLOT="0"
KEYWORDS="-* ~amd64"
# Upstream ships it already stripped and static-pie linked.
RESTRICT="bindist mirror strip"

# grok is static, but it unpacks Node.js, Deno and native modules into
# ~/.grok/runtime when the agent-host daemon starts, and those are not.
RDEPEND="
	sys-libs/glibc
	virtual/zlib
"
BDEPEND="app-arch/zstd"

QA_PREBUILT="opt/grok-bin/grok"

src_unpack() {
	# From stdin: zstd skips symlinks, and DISTDIR holds nothing else.
	zstd -dc < "${DISTDIR}/${P}-amd64.zst" > grok || die
}

src_install() {
	exeinto /opt/grok-bin
	doexe grok

	# grok updates itself in place by default. /opt is not writable by users,
	# and the package manager owns this file, so the self-updater is off unless
	# the user explicitly sets GROK_DISABLE_AUTOUPDATER to a falsy value.
	newbin - grok <<-EOF
		#!/bin/sh
		: "\${GROK_DISABLE_AUTOUPDATER:=1}"
		export GROK_DISABLE_AUTOUPDATER
		exec "${EPREFIX}/opt/grok-bin/grok" "\$@"
	EOF
	# The other two names upstream's installer creates for the same program.
	dosym grok /usr/bin/agent
	dosym grok /usr/bin/agent-host
}

pkg_postinst() {
	elog "Sign in with 'grok' (interactive), or set XAI_API_KEY for headless use."
	elog "Updates come through Portage: 'grok update' is disabled by default."
	elog
	elog "The agent-host daemon unpacks about 400 MB (Node.js, Deno and the agent"
	elog "runtime) into ~/.grok/runtime of each user. Portage does not track it: old"
	elog "copies can be deleted while grok is closed, and the current one is"
	elog "unpacked again when it is missing."

	local v
	for v in ${REPLACING_VERSIONS}; do
		if ver_test "${v}" -lt 2; then
			ewarn
			ewarn "The licence changed: 1.x was Apache-2.0, but 2.x embeds the Cursor"
			ewarn "agent runtime, which states no licence, so the package is now"
			ewarn "all-rights-reserved and may not be redistributed."
			break
		fi
	done
}
