# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# Terminal side of Grok Build, the product Cursor was renamed to; the desktop
# editor of the same product is app-editors/cursor.
DESCRIPTION="Grok Build (formerly Cursor) terminal coding agent, the grok command"
HOMEPAGE="https://grok.com/product/build https://github.com/xai-org/grok-build"
# The Rust source in xai-org/grok-build has no tags or releases and trails the
# shipped binary by months, so the released build is packaged instead. The npm
# per-platform package is the payload behind the @xai-official/grok wrapper's
# optionalDependencies; its URL is immutable per version, unlike the x.ai CDN
# artifact, which also has no file extension.
GROK_BASE="https://registry.npmjs.org/@xai-official"
SRC_URI="
	amd64? (
		${GROK_BASE}/grok-linux-x64/-/grok-linux-x64-${PV}.tgz
			-> ${P}-amd64.tgz
	)
"
S="${WORKDIR}/package"

# Apache-2.0: grok itself and the code ported from openai/codex. MIT: code
# ported from sst/opencode. The binary embeds ripgrep (MIT or Unlicense) and,
# in some release builds, ugrep (BSD) and bfs (0BSD) -- THIRD_PARTY_NOTICES.md.
LICENSE="Apache-2.0 MIT BSD 0BSD || ( MIT Unlicense )"
SLOT="0"
KEYWORDS="-* ~amd64"
# Upstream ships it already stripped and static-pie linked.
RESTRICT="strip"

BDEPEND="app-arch/brotli"

QA_PREBUILT="opt/grok-bin/grok"

src_unpack() {
	default

	# npm caps tarball size, so upstream ships the binary brotli-compressed
	# and its node launcher decompresses it on first run. Do that here instead,
	# which also drops the need for nodejs at runtime.
	brotli -d -o "${S}/bin/grok" "${S}/bin/grok.br" || die
}

src_install() {
	exeinto /opt/grok-bin
	doexe bin/grok

	# grok updates itself in place by default. /opt is not writable by users,
	# and the package manager owns this file, so the self-updater is off unless
	# the user explicitly sets GROK_DISABLE_AUTOUPDATER to a falsy value.
	newbin - grok <<-EOF
		#!/bin/sh
		: "\${GROK_DISABLE_AUTOUPDATER:=1}"
		export GROK_DISABLE_AUTOUPDATER
		exec "${EPREFIX}/opt/grok-bin/grok" "\$@"
	EOF

	dodoc README.md THIRD_PARTY_NOTICES.md
}

pkg_postinst() {
	elog "Sign in with 'grok' (interactive), or set XAI_API_KEY for headless use."
	elog "Updates come through Portage: 'grok update' is disabled by default."
}
