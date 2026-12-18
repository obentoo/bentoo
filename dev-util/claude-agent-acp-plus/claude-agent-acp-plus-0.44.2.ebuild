# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# From the bundle's sdk-pin.env (scripts/sdk-pin.sh at release time). src_unpack
# dies when they disagree with the bundle, so a bump cannot forget them.
CLAUDE_AGENT_SDK_PV="0.3.351"
# The Claude Code that SDK was released with (its package.json claudeCodeVersion).
CLAUDE_CODE_MIN_PV="2.1.351"

DESCRIPTION="ACP adapter for the Claude Agent SDK, VS Code-parity fork (checkbox-capable)"
HOMEPAGE="https://github.com/zeo-workspace/claude-agent-acp-plus"
# The adapter's bundle (freely licensed code only), and Anthropic's Agent SDK
# JavaScript straight from the npm registry, as Anthropic publishes it: the JS
# package only, never a platform package (that one is the Claude CLI, which
# comes from dev-util/claude-code).
SRC_URI="
	https://github.com/zeo-workspace/claude-agent-acp-plus/releases/download/v${PV}/${P}-bundle.tar.gz -> ${P}.tar.gz
	https://registry.npmjs.org/@anthropic-ai/claude-agent-sdk/-/claude-agent-sdk-${CLAUDE_AGENT_SDK_PV}.tgz
		-> anthropic-claude-agent-sdk-${CLAUDE_AGENT_SDK_PV}.tgz
"
# The bundle is flat (dist/, node_modules/, package.json at its root), so it is
# unpacked into ${S} by hand.
S="${WORKDIR}/${P}"

# Apache-2.0: the adapter. MIT ISC BSD BSD-2 Unlicense: its npm dependencies.
# all-rights-reserved: @anthropic-ai/claude-agent-sdk ("(c) Anthropic PBC. All
# rights reserved", its LICENSE.md), which this ebuild fetches from npm and
# installs. The other @anthropic-ai package installed, @anthropic-ai/sdk, is
# Apache-2.0. No Claude CLI is installed by this package.
LICENSE="Apache-2.0 MIT ISC BSD BSD-2 Unlicense all-rights-reserved"
SLOT="0"
# Pure JavaScript (no prebuilt ELF), so no "-*"; amd64 only because
# dev-util/claude-code is keyworded only there in this overlay.
KEYWORDS="~amd64"
# bindist: the installed image holds the Agent SDK's all-rights-reserved
# JavaScript, so a binary package of it must not be redistributed.
# mirror: the same SDK tarball is in SRC_URI; Gentoo mirrors must not copy it.
# (The GitHub bundle alone would need neither: it is all free software now.)
# strip: dropped, there is no ELF to strip.
RESTRICT="bindist mirror"

# The adapter finds Claude Code through PATH (src/claude-cli-path.ts): the SDK's
# platform package is never installed here. The floor follows the SDK pin.
RDEPEND="
	>=net-libs/nodejs-24
	>=dev-util/claude-code-${CLAUDE_CODE_MIN_PV}
"

src_unpack() {
	mkdir "${S}" || die
	cd "${S}" || die
	unpack "${P}.tar.gz"

	# The bundle must carry no Anthropic Agent SDK and no Claude CLI.
	if [[ -n $(find node_modules -name 'claude-agent-sdk*' -print -quit) ]]; then
		die "the bundle carries @anthropic-ai/claude-agent-sdk*; it must carry free code only"
	fi
	if [[ -n $(find node_modules -type f \( -name claude -o -name claude.exe \) -print -quit) ]]; then
		die "the bundle carries a file named claude"
	fi

	# The pins above must be the ones this release was built against.
	local want="CLAUDE_AGENT_SDK_PV=${CLAUDE_AGENT_SDK_PV}"$'\n'"CLAUDE_CODE_MIN_PV=${CLAUDE_CODE_MIN_PV}"
	[[ $(<sdk-pin.env) == "${want}" ]] \
		|| die "sdk-pin.env says: $(tr '\n' ' ' < sdk-pin.env); update the two pins in this ebuild"

	# npm tarballs unpack into package/.
	mkdir -p "${WORKDIR}/sdk" node_modules/@anthropic-ai || die
	cd "${WORKDIR}/sdk" || die
	unpack "anthropic-claude-agent-sdk-${CLAUDE_AGENT_SDK_PV}.tgz"
	mv package "${S}/node_modules/@anthropic-ai/claude-agent-sdk" || die
}

src_compile() {
	:
}

src_install() {
	insinto /usr/lib/node_modules/${PN}
	doins -r dist node_modules package.json
	dodoc README.md

	# Executable wrapper: doins strips the +x bit, so the wrapper itself
	# carries it via fperms. /opt/bin goes LAST on PATH: that is where
	# dev-util/claude-code installs claude, and a kekkai jail in --lockdown
	# resets PATH to one without it (measured 2026-12-16, kekkai 3.7.1); last,
	# so a claude earlier on the user's PATH still wins.
	dodir /usr/bin
	cat > "${ED}/usr/bin/claude-agent-acp-plus" <<-EOF || die
		#!/bin/sh
		PATH="\${PATH:+\${PATH}:}${EPREFIX}/opt/bin" exec node "${EPREFIX}/usr/lib/node_modules/${PN}/dist/index.js" "\$@"
	EOF
	fperms +x /usr/bin/claude-agent-acp-plus
}

pkg_postinst() {
	elog "The adapter is installed as the 'claude-agent-acp-plus' executable."
	elog ""
	elog "In Zed, point your agent_servers \"command\" at \"claude-agent-acp-plus\""
	elog "to use this VS Code-parity fork (AskUserQuestion multiSelect -> array/anyOf)."
	elog ""
	elog "It runs the Claude Code from dev-util/claude-code (/opt/bin/claude)."
	elog "Set CLAUDE_CODE_EXECUTABLE to run another one."
	elog ""
	elog "Restart Zeo's agents (or Zeo) after updating: running agent processes"
	elog "keep the old adapter code."
}
