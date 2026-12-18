# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# From the bundle's sdk-pin.env (scripts/strip-bundle.sh at release time).
# src_unpack dies when they disagree with the bundle.
CLAUDE_AGENT_SDK_PV="0.3.351"
# The Claude Code that SDK was released with (its package.json claudeCodeVersion).
CLAUDE_CODE_MIN_PV="2.1.351"

DESCRIPTION="Run the Claude Code TUI in Zed's agent panel via an ACP-over-PTY bridge"
HOMEPAGE="https://github.com/zeo-workspace/claude-agent-tui"
# Upstream GitHub repo/release asset is still named 'claude-agent-tui'; the
# package was renamed to claude-agent-acp-tui. Anthropic's Agent SDK
# JavaScript comes straight from the npm registry (the JS package only; the
# Claude CLI comes from dev-util/claude-code).
SRC_URI="
	https://github.com/zeo-workspace/claude-agent-tui/releases/download/v${PV}/claude-agent-tui-${PV}.tar.gz -> ${P}.tar.gz
	https://registry.npmjs.org/@anthropic-ai/claude-agent-sdk/-/claude-agent-sdk-${CLAUDE_AGENT_SDK_PV}.tgz
		-> anthropic-claude-agent-sdk-${CLAUDE_AGENT_SDK_PV}.tgz
"
S="${WORKDIR}/claude-agent-tui-${PV}"

# Apache-2.0: the bridge. MIT ISC BSD BSD-2 Unlicense: its npm dependencies
# (node-pty is MIT). all-rights-reserved: @anthropic-ai/claude-agent-sdk, fetched
# from npm and installed ("(c) Anthropic PBC. All rights reserved").
LICENSE="Apache-2.0 MIT ISC BSD BSD-2 Unlicense all-rights-reserved"
SLOT="0"
# node-pty's pty.node is still a prebuilt x64 ELF.
KEYWORDS="-* ~amd64"
# bindist mirror: the installed image holds the Agent SDK's all-rights-reserved
# JavaScript, and the same tarball is in SRC_URI. strip: node-pty's prebuilt.
RESTRICT="mirror strip bindist"

RDEPEND="
	>=net-libs/nodejs-24
	>=dev-util/claude-code-${CLAUDE_CODE_MIN_PV}
"

QA_PREBUILT="usr/lib/node_modules/${PN}/node_modules/node-pty/build/Release/pty.node"

src_unpack() {
	unpack "${P}.tar.gz"
	cd "${S}" || die

	# The bundle must carry no Anthropic Agent SDK and no Claude CLI.
	if [[ -n $(find node_modules -name 'claude-agent-sdk*' -print -quit) ]]; then
		die "the bundle carries @anthropic-ai/claude-agent-sdk*; it must carry free code only"
	fi
	if [[ -n $(find node_modules -type f \( -name claude -o -name claude.exe \) -print -quit) ]]; then
		die "the bundle carries a file named claude"
	fi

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
	dodoc README.md NOTICE

	# Executable wrapper: doins strips the +x bit, so the wrapper itself
	# carries it via fperms. The bridge resolves `claude` on PATH only;
	# /opt/bin (dev-util/claude-code) goes LAST, because a kekkai jail in
	# --lockdown resets PATH to one without it (measured 2026-12-16, kekkai
	# 3.7.1), and last so a claude earlier on the user's PATH still wins.
	dodir /usr/bin
	cat > "${ED}/usr/bin/claude-agent-acp-tui" <<-EOF || die
		#!/bin/sh
		PATH="\${PATH:+\${PATH}:}${EPREFIX}/opt/bin" exec node "${EPREFIX}/usr/lib/node_modules/${PN}/dist/index.js" "\$@"
	EOF
	fperms +x /usr/bin/claude-agent-acp-tui
}

pkg_postinst() {
	elog "The bridge is installed as the 'claude-agent-acp-tui' executable."
	elog ""
	elog "To enable it in Zed, add the following to ~/.config/zed/settings.json:"
	elog ""
	elog "    \"agent_servers\": {"
	elog "        \"Claude Agent TUI\": { \"command\": \"claude-agent-acp-tui\", \"args\": [] }"
	elog "    }"
	elog ""
	elog "Restart Zeo's agents (or Zeo) after updating: running agent processes"
	elog "keep the old adapter code."
}
