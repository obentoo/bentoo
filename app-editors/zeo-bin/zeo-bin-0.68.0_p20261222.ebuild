# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit xdg

# The prebuilt form of app-editors/zeo at the same ${PV}: the same Zed commit and
# the same patch series, compiled for x86-64-v3 by
# zed-patches/scripts/release-portable.sh -- in a Debian 12 container with the
# official Rust toolchain, the build that also makes the .deb, .rpm, AppImage and
# Flatpak. Up to -r1 it was built on a Gentoo host, whose Rust standard library
# targets znver5 and put AVX-512 into the binary; this build refuses any
# compiler-generated AVX-512 that is not behind a run-time CPU check (one
# module is: the aes crate's VAES backend, since 0.54.0). PROVENANCE.txt inside
# the tarball names the commit, every patch with its sha256, the toolchains and
# the flags.
EGIT_COMMIT="f8d55a03a6e2e625a8e26b69aee45035e07a6e0f"

DESCRIPTION="Zeo - the Zed editor, rebranded, with the bentoo patch series (binary)"
HOMEPAGE="https://github.com/zeo-workspace/zeo https://zed.dev"
# The tarball is an asset of the Zeo release tagged v${PVR}, which also carries
# PROVENANCE and SHA256SUMS; until 2026-10-03 it was served from R2, which still
# holds the same bytes under the same name. ${PF}, not ${P}: the name carries
# zeo's revision, because a zeo revbump is a different binary and no host may
# serve new bytes under a name an older Manifest already pins.
SRC_URI="https://github.com/zeo-workspace/zeo/releases/download/v${PVR}/${PF}-amd64.tar.xz"
S="${WORKDIR}/${PF}"

# The Corresponding Source of this binary (GPL-3 section 6) is the Zed tarball
# named by EGIT_COMMIT, the GPUI tarball app-editors/zeo names as GPUI_COMMIT
# (since 0.54.0), plus the patches in app-editors/zeo/files/ at this ${PV};
# PROVENANCE.txt carries the exact list.
LICENSE="GPL-3+
	Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD-2 BSD Boost-1.0
	CC0-1.0 CDLA-Permissive-2.0 ISC LGPL-3 MIT MIT-0 MPL-2.0 UoI-NCSA
	Unicode-3.0 ZLIB BZIP2
"
SLOT="0"
KEYWORDS="-* ~amd64"
# Only the dependency half of these flags is honest on a binary: the
# integration patches are compiled in either way, and these decide whether what
# they talk to is pulled in -- the two ACP adapters, for claude-code-ide
# (patch 0002) the claude CLI that connects to the IDE server in Zeo-spawned
# terminals, and for kekkai (patches 0057, 0141, 0144, 0146, 0150, 0152, 0158, 0159, 0160, 0161, 0163,
# 0165, 0168, 0235; in the binary since 0.19.2) the sandbox the agents are started in -- sys-apps/kekkai,
# which replaced ai-jail (Zeo still runs an installed ai-jail for one release, 0235; the ai-jail
# packages left the overlay on 2026-12-11). The flag was named ai-jail until 0.40.0 (operator, 2026-12-01).
# agent_sandbox.mask_host is on by default since 0.22.0 (0158), and refused without --mask-host.
# kyomei: the prebuilt binary always carries the Claude Accounts (kyomei) page (0219) and,
# since 0.38.0, delivers an account to every project, jailed or not (0223), so the flag only
# installs the program and needs no other flag.
# azukari: since 0.46.0 the binary starts an MCP server whose env holds references to secrets
# through azukari (0270) and, on Linux, finds keys left in plain text on the Secrets page (0271);
# the flag only installs the program (operator, 2026-12-04).
# azukari >= 0.4.0 since 0.68.0: it keeps the secrets itself and resolves [azukari:VARIABLE:ID],
# the only reference Zeo writes (0675), as app-editors/zeo requires.
# kekkai >= 3.10.2-r1 since 0.68.0: --secret-if-set starts a jail without a secret the user did
# not release (0677), as app-editors/zeo requires.
# kyomei >= 0.7.0 since 0.50.0: the AI Accounts page adds a setup token through
# `kyomei add --setup-token` (0292), as app-editors/zeo requires.
# kyomei >= 0.9.0 since 0.61.0: kyomei holds which account each project uses, the active
# account and the disabled ones, and Zeo reads them from it (0375), as app-editors/zeo requires.
# kyomei >= 0.10.0 since 0.63.0: a moved project re-keys kyomei's records with `kyomei move-dir`
# and the host's own login comes back with `kyomei restore --host` (0394, 0395), as
# app-editors/zeo requires.
# claude-agent-acp-plus >= 0.45.0 since 0.64.0: the first release with session/rewind, which
# takes an edited message's own thread back (0450), as app-editors/zeo requires.
# kyomei >= 0.10.1 since 0.64.1: its exit code says whether a badge left the folder (0478).
# spell and jupyter since 0.66.0 (operator, 2026-12-23), as in app-editors/zeo: hunspell with
# its L10N dictionaries for the message box, and the Python kernel of a notebook (off).
IUSE="+azukari +kekkai +claude-agent-acp-plus +claude-agent-acp-tui +claude-code-ide +kyomei
	+spell +voice gnome jupyter kde pdf"
# Never bindist: redistributing this binary is the reason the package exists.
RESTRICT="mirror strip"

# NEEDED is measured on the shipped binary with scanelf (unchanged since -r2,
# whose libX11-xcb x11-libs/libX11 provides). The dlopen()ed
# libraries are invisible to scanelf and are listed from what gpui loads at run
# time: Vulkan, the Wayland client and libX11.
# sys-apps/xdg-desktop-portal is neither: gpui reaches it over D-Bus (ashpd) for
# file dialogs and screen capture, from both its X11 and Wayland backends, so
# app-editors/zeo carries it unconditionally and so does this binary since -r2.
# The floors below are the ones zeo-patches' `companions` table names; check-sync.sh fails when one is lower.
# pdf? pulls a PDF reader for the PDFs Zeo hands to the desktop (Zed #45819: no viewer
# inside the editor, operator 2026-12-10). Off by default; kde -> okular, gnome -> papers,
# neither -> mupdf.
# dev-vcs/git since 0.66.0: the git panel, blame, branches, worktrees and the agents' file
# checkpoints all run the git command, as app-editors/zeo requires.
RDEPEND="
	dev-vcs/git
	!app-editors/zed
	!app-editors/zed-bin
	!app-editors/zeo
	media-libs/alsa-lib
	dev-libs/glib:2
	x11-libs/libxcb
	x11-libs/libxkbcommon[X]
	media-libs/vulkan-loader
	dev-libs/wayland
	x11-libs/libX11
	sys-apps/xdg-desktop-portal
	|| (
		media-fonts/dejavu
		media-fonts/cantarell
		media-fonts/noto
		media-fonts/ubuntu-font-family
	)
	kekkai? ( >=sys-apps/kekkai-3.10.2-r1 )
	kyomei? ( >=app-crypt/kyomei-0.10.1 )
	azukari? ( >=app-crypt/azukari-0.4.0 )
	claude-agent-acp-plus? ( >=dev-util/claude-agent-acp-plus-0.45.0 )
	voice? ( app-accessibility/whisper-models[base] )
	claude-agent-acp-tui? ( >=dev-util/claude-agent-acp-tui-0.17.9 )
	claude-code-ide? ( dev-util/claude-code )
	jupyter? ( dev-python/ipykernel )
	spell? ( app-text/hunspell )
	pdf? (
		kde? ( kde-apps/okular )
		gnome? ( app-text/papers )
		!kde? ( !gnome? ( app-text/mupdf ) )
	)
"

QA_PREBUILT="
	usr/bin/zeo
	usr/libexec/zeo-editor
	usr/libexec/zeo-remote-server
"

pkg_pretend() {
	# Compiled for x86-64-v3. On an older CPU the editor dies with SIGILL at the
	# first AVX2 instruction, which reads as a crash rather than as the wrong
	# package; this turns it into a message. Skipped when building for another
	# machine, where this CPU says nothing.
	[[ ${MERGE_TYPE} == buildonly ]] && return
	[[ ${ROOT:-/} != / ]] && return
	local flag missing=()
	for flag in avx2 fma bmi2 movbe; do
		grep -qw "${flag}" /proc/cpuinfo || missing+=( "${flag}" )
	done
	if [[ ${#missing[@]} -gt 0 ]]; then
		eerror "This binary needs an x86-64-v3 CPU (Haswell / Zen 1 or newer)."
		eerror "Missing: ${missing[*]}"
		eerror "Install app-editors/zeo instead, which compiles for this machine."
		die "CPU below x86-64-v3"
	fi
}

src_install() {
	cp -a usr "${ED}"/ || die
	dodoc PROVENANCE.txt
}

pkg_postinst() {
	xdg_pkg_postinst

	# 0.40.0 renamed USE ai-jail to kekkai, with the sandbox (operator, 2026-12-01).
	local v
	for v in ${REPLACING_VERSIONS}; do
		if ver_test "${v}" -lt 0.40.0; then
			elog ""
			elog "The sandbox is called kekkai now (formerly ai-jail), and so is its USE"
			elog "flag: if your package.use sets ai-jail (or -ai-jail) for app-editors/zeo-bin,"
			elog "write kekkai (or -kekkai) instead. sys-apps/kekkai replaces"
			elog "sys-apps/ai-jail; Zeo still runs ai-jail when kekkai is not installed."
			elog "The setting agent_sandbox.ai_jail_path is now agent_sandbox.kekkai_path;"
			elog "the old key is still read."
			break
		fi
	done

	# 0.68.0 works with azukari 0.4, which reads neither secret:// nor a keyring (0675-0678).
	if use azukari; then
		for v in ${REPLACING_VERSIONS}; do
			if ver_test "${v}" -lt 0.68.0; then
				elog ""
				elog "Secrets are azukari's now, in encrypted KeePass files instead of the system"
				elog "keyring, and secret:// references no longer work. Settings -> Secrets lists"
				elog "the files that still have one; for each, run"
				elog "    azukari import --apply FILE"
				elog "which finds the old value and writes the new reference."
				break
			fi
		done
	fi

	elog "Zeo (binary) installed. Launch with: zeo"

	if use claude-agent-acp-plus; then
		elog ""
		elog "Claude Agent (Plus) is available in Zeo's agent panel by default and runs"
		elog "the adapter installed as /usr/bin/claude-agent-acp-plus. No settings.json"
		elog "entry is needed."
	fi

	if use claude-agent-acp-tui; then
		elog ""
		elog "Claude Agent TUI is available in Zeo's agent panel by default and runs"
		elog "the bridge installed as /usr/bin/claude-agent-acp-tui. No settings.json"
		elog "entry is needed."
	fi

	if use claude-code-ide; then
		elog ""
		elog "Claude Code IDE integration uses an unofficial, reverse-engineered"
		elog "protocol that may break without notice."
		elog "It activates automatically in Zeo-spawned terminals via environment"
		elog "variables; no settings.json configuration is needed."
		elog "Verify the connection by running /ide inside 'claude'."
	fi

	elog ""
	elog "Zeo also uses these when they are installed, and works without them:"
	elog "  direnv  loads a project's .envrc into its terminals, tasks and servers"
	elog "  uv      (dev-python/uv) installs the notebook kernel into a uv project"
	if ! use jupyter; then
		elog "To run Python notebooks, set USE=jupyter or install ipykernel in the"
		elog "project's own virtual environment."
	fi
}
