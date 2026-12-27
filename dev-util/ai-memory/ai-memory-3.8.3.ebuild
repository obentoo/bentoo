# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# CRATES holds only top-ups: the bulk of the crates comes from a single tarball
# in SRC_URI instead. Listing them inline works -- it is what this package did
# first, and it built -- but Portage answers it with
#
#   QA Notice: This package uses a very large number of CRATES. Please provide
#   a crate tarball instead and fetch it via SRC_URI.
#
# and it puts ~490 DIST lines (151 KiB) in the Manifest. Same precedent as
# dev-util/codex in this overlay.
#
# REGENERATING IT ON A BUMP -- the tarball is NOT produced by upstream and no
# CI makes it, so a bump that skips this fails at fetch time. From the unpacked
# source, and from the workspace MEMBER, never the workspace root (pycargoebuild
# refuses the root with "The specified directory is a workspace root"):
#
#   cd crates/ai-memory-cli
#   name="${PN}-${CRATES_PV}-crates.tar.xz"
#   pycargoebuild -w --crate-tarball-path "${DISTDIR}/${name}" \
#       -d "${DISTDIR}" -o /tmp/throwaway.ebuild -f -M .
#   npx --yes wrangler@latest r2 object put "obentoo-distfiles/${name}" \
#       --file="${DISTDIR}/${name}" --content-type=application/x-xz --remote
#
# The --remote is load-bearing: without it wrangler writes to local dev storage,
# prints "Upload complete" and the object never reaches the bucket. Run it from
# /home/otaku/Projetos/git/bentoo so the wrangler profile resolves to "bentoo";
# the default profile is a different account entirely.
#
# `-o /dev/null` (what this recipe used to say) is NOT usable: pycargoebuild
# writes the ebuild through a tempfile in the DESTINATION directory, so it dies
# with PermissionError on /dev and leaves behind a plausible-looking tarball
# built from whatever was already cached. A real run takes ~3 min and logs
# "Processed N out of <total>" followed by "Crate tarball written to"; an
# aborted one finishes in seconds without them. `-M` keeps it from calling
# `pkgdev manifest` on the whole overlay by itself.
#
# Verified for 2.1.0, 2.2.2, 2.4.0 and 2.5.0: the member-scoped run covers all
# 494 external crates the workspace resolves -- generated list and the previous
# inline CRATES list were compared entry by entry, with no difference in either
# direction.
#
# 3.4.0 regenerated the tarball (516 registry crates) and dropped the nine
# inline top-ups that 3.1.0 through 3.2.10 had accumulated: the lock moved
# rmcp 2.2 -> 3.8 and darling 0.23 -> 0.24 and added the fluent / unic-langid
# localization stack (base64 0.23, fluent-*, intl-*, self_cell, type-map).
# The tarball was checked against the lock's `source = "registry+..."`
# entries, 516 = 516 in both directions. Top up inline again only for a lock
# change of one or two crates; anything bigger regenerates.
#
# 3.4.6 added a single crate to the lock, win-custody 0.1.2 (a cfg(windows)
# dependency cargo still resolves offline), so it is topped up inline over
# the 3.4.5 tarball: 526 + 1 = 527 against the lock.
#
# 3.4.7 moved one more, quinn-udp 0.5.14 -> 0.5.16 (via quinn 0.11.9), and the
# build died with "failed to select a version for the requirement
# `quinn-udp = "^0.5"` (locked to 0.5.16)". Topped up inline the same way;
# the stale 0.5.14 in the tarball is harmless. Checked against the lock's
# registry entries: 527 = 527, nothing missing.
#
# 3.5.0 moved libz-sys 1.1.31 -> 1.1.33 (via libgit2-sys 0.18.4, git2 0.21,
# ai-memory-consolidate), and the build died with "failed to select a version
# for the requirement `libz-sys = "^1.1.0"` (locked to 1.1.33)". Topped up
# inline over the 3.4.5 tarball; checked against the lock's registry entries:
# 527 = 527, nothing else missing.
#
# 3.5.1 moved rustix 1.1.4 -> 1.1.6 (via tempfile 3.27, ai-memory-store), and
# the build died with "failed to select a version for the requirement
# `rustix = "^1.1.4"` (locked to 1.1.6)". Topped up inline the same way;
# checked against the lock's registry entries: 525 in the lock, all of them
# in the tarball or below, nothing else missing.
#
# 3.6.1 moved url 2.5.8 -> 2.5.9, which pulls form_urlencoded 1.2.2 -> 1.2.3
# (via reqwest 0.12, ai-memory-wiki), and the build died with "failed to
# select a version for the requirement `url = "^2.4"` (locked to 2.5.9)".
# Topped up inline the same way; checked against the lock's registry
# entries: 525 in the lock, all in the tarball or below, nothing else missing.
#
# 3.6.7 regenerated the tarball: upstream dropped the zip2 git pin for
# crates.io's zip 9.9.0 and the lock moved candle 0.11.0 -> 0.11.1,
# tokenizers 0.22 -> 0.23, fancy-regex, regex-automata/-syntax, zeroize and
# typed-path, added daachorse, nix 0.31 and constant_time_eq, and dropped
# onig (525 -> 528). That retires the six inline top-ups above. Checked
# against the lock's registry entries: 528 = 528 in both directions.
#
# 3.7.1 moved pin-project-lite 0.2.17 -> 0.2.19 (via tracing 0.1.44,
# ai-memory-core), and the build died with "failed to select a version for
# the requirement `pin-project-lite = "^0.2.9"` (locked to 0.2.19)". Topped
# up inline over the 3.6.7 tarball; checked against the lock's registry
# entries: 528 in the lock, 527 in the tarball + 1 inline, nothing missing.
#
# 3.7.4 moved serde_json 1.0.150 -> 1.0.157 (ai-memory-core), and the build
# died with "failed to select a version for the requirement `serde_json =
# "^1"` (locked to 1.0.157)". Topped up inline over the 3.6.7 tarball;
# checked against the lock's registry entries: 528 in the lock, 526 in the
# tarball + 2 inline, nothing missing.
#
# 3.7.7 regenerated the tarball: upstream refreshed the whole lock, 204 of its
# registry crates were in neither the 3.6.7 tarball nor the inline list
# (528 -> 506). That retires the two inline top-ups above. Checked against the
# lock's registry entries: 506 = 506 in both directions.
#
# 3.8.0 moved or added 57 registry crates (git2 0.22, rusqlite 0.43, rmcp 3.13,
# serde-saphyr 3.1, the jiff and mermaid-rs-renderer stacks, ...). They are
# listed inline over the 3.7.7 tarball, which still carries the other 463;
# checked against the lock's registry entries: 520 in the lock, 463 + 57,
# nothing missing. Fold them into the next regenerated tarball.
#
# 3.8.1 added four, embed-resource 3.0.12 and the vswhom / vswhom-sys / winreg
# it pulls in (a build dependency for the Windows resource file that cargo still
# resolves offline). Listed inline the same way; checked against the lock's
# registry entries: 524 in the lock, 463 + 61, nothing missing.
#
# 3.8.2 moved notify 8.2.2 -> 9.0.1, which adds xxhash-rust 0.8.21 (BSL-1.0,
# hence Boost-1.0 in LICENSE). Listed inline the same way; checked against the
# lock's registry entries: 525 in the lock, 462 + 63, nothing missing.
CRATES="
	autocfg@1.5.2
	core_maths@0.1.1
	dirs@7.0.0
	dirs-sys@0.5.0
	dispatch2@0.3.1
	embed-resource@3.0.12
	fontconfig-parser@0.5.9
	fontdb@0.23.0
	git2@0.22.0
	granit-parser@3.1.0
	jiff@1.1.1
	jiff-core@1.1.1
	jiff-static@1.1.1
	jiff-tzdb@1.0.0
	jiff-tzdb-platform@1.0.0
	json5@1.3.8
	jsonc-parser@0.34.2
	libgit2-sys@0.19.0+2.0.0
	libsqlite3-sys@0.40.0
	lock_api@0.5.0
	mermaid-rs-renderer@0.3.1
	notify@9.0.1
	objc2@0.6.5
	objc2-encode@4.1.0
	objc2-foundation@0.3.2
	objc2-io-kit@0.3.2
	objc2-open-directory@0.3.2
	parking_lot@0.13.0
	parking_lot_core@0.10.0
	pulldown-cmark@0.13.6
	redox_syscall@0.9.5
	redox_users@0.5.3
	rmcp@3.13.0
	roxmltree@0.21.3
	rstest@0.29.1
	rstest_macros@0.29.1
	rusqlite@0.43.0
	serde-saphyr@3.1.0
	shlex@1.3.0
	slotmap@1.1.1
	sysinfo@0.40.5
	tower-http@0.7.1
	ttf-parser@0.25.1
	ucd-trie@0.1.8
	unicode-general-category@1.1.0
	unicode-normalization@0.1.26
	vswhom@0.1.0
	vswhom-sys@0.1.3
	windows@0.62.2
	windows-collections@0.3.2
	windows-core@0.62.2
	windows-future@0.3.2
	windows-implement@0.60.2
	windows-interface@0.59.3
	windows-numerics@0.3.1
	windows-registry@0.101.0
	windows-result@0.101.0
	windows-result@0.4.1
	windows-strings@0.101.0
	windows-strings@0.5.1
	windows-threading@0.2.1
	winreg@0.56.0
	xxhash-rust@0.8.21
"

# 3.1.0 through 3.6.5 pinned zip to a zip2 git commit through upstream's
# [patch.crates-io] (crates.io had yanked every zip 8.x compatible with candle
# 0.11), carried here as a GIT_CRATES entry plus a src_prepare sed. 3.6.7
# moved to crates.io's zip 9.9.0 and dropped the patch, so both are gone.

# Version of the crates tarball to fetch, which is NOT always ${PV}: when a
# bump leaves the external crate set untouched, the previous artifact is
# reused instead of re-uploading a byte-identical 36 MiB file (2.1.1 reused
# 2.1.0's this way).
#
# 2.2.2 could NOT reuse it: the lock moved rustls 0.23.40 -> 0.23.45 and
# rustls-webpki 0.103.13 -> 0.103.15, and the stale tarball still fetched,
# so the failure landed in src_compile as "failed to select a version for
# the requirement `rustls` (locked to 0.23.45)". Comparing the lock's
# `source = "registry+..."` entries against cargo_home/gentoo/ in the
# candidate tarball is the check that catches it before that.
#
# 2.4.0 repeated it, one release later: the lock gained rmcp 2.2.0,
# rmcp-macros 2.2.0, sse-stream 0.2.6, utf16_iter 1.0.5 and write16 1.0.0
# (490 -> 492 crates), and the build died with "failed to select a version for
# the requirement `rmcp = "^2.2"` (locked to 2.2.0)". Same shape, same fix.
#
# 2.5.0, a third time: zip 8.6 pulled in zopfli 0.8.3 and zlib-rs 0.6.3
# (492 -> 494), and the build died with "no matching package named `zopfli`
# found ... required by package `zip v8.6.0`".
#
# 2.6.7, a fourth time, and this one was an autoupdate bump that moved PV
# alone: the YAML layer swapped serde_yaml + unsafe-libyaml for serde-saphyr
# (+ granit-parser and friends) and quinn-proto went 0.11.15 -> 0.11.19
# (494 -> 503), and the build died with "no matching package named
# `serde-saphyr` found".
#
# 3.0.1, a fifth time, again an autoupdate bump that moved PV alone: the lock
# moved rustls 0.23.45 -> 0.23.46, and the build died with "failed to select a
# version for the requirement `rustls = "^0.23"` (locked to 0.23.46)" -- the
# same message 2.2.2 hit. 503 crates, set unchanged in size.
#
# BUMP THIS to ${PV} (and run the recipe above) the moment the lock's external
# packages change -- a stale tarball still FETCHES, so the failure would land
# in src_compile as a missing crate rather than here.
#
# 3.4.0, a sixth time: see the CRATES comment above for the lock diff.
#
# 3.4.5, a seventh time, again an autoupdate bump that moved PV alone: the
# lock gained rusqlite 0.32 -> 0.41 (libsqlite3-sys 0.39, hashlink 0.12,
# rsqlite-vfs, sqlite-wasm-rs), refinery 0.8 -> 0.10, rmcp 3.8 -> 3.9,
# thiserror 2.0.18 -> 2.0.21, toml 1.2 and the digest 0.11 / sha2 0.11 stack
# (516 -> 526), and the build died with "failed to select a version for the
# requirement `thiserror = "^2"` (locked to 2.0.21)". Regenerated: 526 = 526
# against the lock in both directions.
CRATES_PV="3.7.7"

# Upstream pins channel 1.95 in rust-toolchain.toml; the workspace is
# edition 2024 and declares rust-version = "1.95".
RUST_MIN_VER="1.95"

inherit cargo shell-completion systemd tmpfiles toolchain-funcs

DESCRIPTION="Local-first long-term memory MCP server for AI coding agents"
HOMEPAGE="https://github.com/akitaonrails/ai-memory"
SRC_URI="
	https://github.com/akitaonrails/ai-memory/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://distfiles.obentoo.org/${PN}-${CRATES_PV}-crates.tar.xz
	${CARGO_CRATE_URIS}
"

# License for the package itself
LICENSE="MIT"
# Dependent crate licenses
LICENSE+="
	Apache-2.0 BSD Boost-1.0 CC0-1.0 CDLA-Permissive-2.0 ISC MIT MPL-2.0
	Unicode-3.0 ZLIB
"
SLOT="0"
KEYWORDS="~amd64"
# No USE flag for the LLM crate's `local-embeddings` feature, and that is a
# measurement rather than an omission.  The feature is default-on in
# crates/ai-memory-llm (`default = ["local-embeddings"]`), which is what the
# official x86_64/aarch64 release binaries ship, and it is pure-Rust CPU BERT
# inference: no CUDA, ROCm, SYCL or Metal feature is enabled anywhere in the
# graph, so nobody is being handed an accelerator dependency by leaving it on.
#
# It cannot be turned off from a `-p ai-memory-cli` build either.
# crates/ai-memory-cli/Cargo.toml takes the dependency as
# `ai-memory-llm.workspace = true` with no feature spec, and cargo has no
# command-line way to clear a *dependency's* default features.  Adding
# `default-features = false` there alone is rejected outright:
#
#     error inheriting `ai-memory-llm` from workspace root manifest's
#     `workspace.dependencies.ai-memory-llm`
#     `default-features = false` cannot override workspace's `default-features`
#
# and even past that the CLI would not compile: config.rs and commands/serve.rs
# name `EmbedderChoice::Local`, `LOCAL_MODEL`, `model_present` and `fetch_model`
# with no `#[cfg(feature = ...)]` around them, and "local" is the default
# embedding provider when none is configured.
#
# CONDITION TO REVISIT: expose the flag once upstream adds a feature
# passthrough in crates/ai-memory-cli (or once those call sites are cfg-gated).
# Until then a flag here would either be a no-op or an FTBFS.
IUSE="+systemd"

# app-misc/ca-certificates because reqwest is built with
# `rustls-tls-native-roots`: it reads the PLATFORM trust store rather than a
# bundled webpki root set, so an empty store means every provider call fails
# with UnknownIssuer.
#
# The account is NOT created from upstream's sysusers.d drop-in (which this
# ebuild deliberately does not install); it comes from acct-user/ai-memory and
# acct-group/ai-memory, whose home is the /var/lib/ai-memory the unit declares
# as its StateDirectory.
# The acct-* pair is in DEPEND as well as RDEPEND, and that is load-bearing
# rather than belt-and-braces: src_install runs `fowners root:ai-memory` on
# /etc/ai-memory/env, and fowners is a chown against the BUILD host's account
# database, which only DEPEND guarantees is populated. With them in RDEPEND
# alone the install phase dies with "chown: invalid group: root:ai-memory" on
# any machine that does not already have the account. Same shape as
# net-misc/apt-cacher-ng and net-misc/asterisk in ::gentoo.
DEPEND="
	acct-group/ai-memory
	acct-user/ai-memory
"
RDEPEND="
	${DEPEND}
	app-misc/ca-certificates
"

DOCS=( README.md docs/install.md )

src_prepare() {
	default

	# [profile.release] sets strip = "symbols", which hands Portage an
	# already-stripped binary: that trips the pre-stripped QA check and
	# makes FEATURES=splitdebug produce empty debug objects. Let Portage
	# strip. Guarded because a sed that matches nothing exits 0 in silence,
	# and the fix would then die unnoticed at the next bump.
	grep -qF 'strip = "symbols"' Cargo.toml \
		|| die "Cargo.toml no longer sets strip = \"symbols\"; drop this sed"
	sed -i '/^strip = "symbols"$/d' Cargo.toml || die

	# Upstream dropped its zip git pin in 3.6.7; fail loudly if it returns,
	# because the offline build cannot fetch a git dependency.
	grep -q '^zip = { git = ' Cargo.toml \
		&& die "Cargo.toml pins zip to git again; restore GIT_CRATES and the path sed"

	# crates/ai-memory-web/build.rs copies the VENDORED stylesheet into
	# OUT_DIR and only reaches the network when TAILWIND_BUILD=1, which this
	# ebuild never sets. If upstream ever stops vendoring the file, the build
	# script panics with a message about a network regeneration mode -- which
	# reads like a sandbox failure and is not one. Fail here instead, where
	# the cause is stated.
	[[ -f crates/ai-memory-web/static/tailwind.css ]] \
		|| die "crates/ai-memory-web/static/tailwind.css is gone; upstream stopped vendoring the stylesheet and the build now needs TAILWIND_BUILD=1 (network)"
}

src_configure() {
	# The workspace has eleven members plus an evals harness; only
	# ai-memory-cli produces the shipped `ai-memory` binary. `-p` lands in
	# ECARGO_ARGS, so src_compile and src_test both inherit it.
	cargo_src_configure -p ai-memory-cli
}

src_test() {
	# Upstream's own PKGBUILD points HOME at a scratch directory for the
	# suite; several tests write under $HOME and the Portage HOME is
	# read-only in some setups.
	local -x HOME="${T}/test-home"
	mkdir -p "${HOME}" || die

	# --lib --tests, and each half of that is deliberate.
	#
	# Upstream's PKGBUILD runs `--bin ai-memory`, which looks like it tests
	# the shipped binary and does not: crates/ai-memory-cli/Cargo.toml sets
	# `test = false` on that target because main.rs is a shim with no tests
	# of its own. cargo still builds a harness when the target is named
	# explicitly, so the phase passes -- having run zero tests. A test phase
	# that cannot fail is worse than none, because it reads as coverage.
	#
	# --lib --tests runs what actually exists: 846 unit tests in the library
	# plus 110 in tests/suite, all passing here against 2.1.0.
	#
	# Doctests are excluded because one of them is not Rust. The example in
	# commands/setup_agent.rs is a `docker run ...` shell snippet in a plain
	# ``` block, so rustdoc compiles it and dies with "unknown start of
	# token: \". That is an upstream defect in a doc comment, not a fault in
	# this package, and it fails identically on a plain `cargo test` outside
	# Portage. Revisit when upstream tags the block `text` or `ignore`.
	#
	# Single-threaded since 3.1.0: the upgrade_e2e tests in tests/suite
	# write a fixture executable and exec it; another test thread forking
	# meanwhile inherits the still-open write fd, and the exec fails with
	# ETXTBSY ("Text file busy"). 2 of 287 failed in parallel; serially all
	# pass, as do the two alone. Serial costs ~80 s for the whole phase.
	# Splitting off the library to keep it parallel does not pay: --tests
	# includes the lib target, so it would run twice (~88 s).
	#
	# Through RUST_TEST_THREADS, not `-- --test-threads=1`: cargo_src_test
	# already appends its own `--`, so a second one turns the flag into a
	# test-name filter that matches nothing -- the phase then "passes" with
	# 0 tests run and all 287 filtered out.
	local -x RUST_TEST_THREADS=1
	cargo_src_test --lib --tests
}

src_install() {
	dobin target/release/${PN}
	einstalldocs

	# Agent hook scripts: shell plus one subdirectory per vendor
	# (claude-code, codex, cursor, ...). Copied with `cp -a` rather than
	# `doins -r` on purpose: the agents EXEC these files, and 80 of the 162
	# ship 0755 upstream while doins forces 0644 on everything it touches.
	# A 0644 hook is a hook that silently never runs, and nothing in the
	# install would have looked wrong. Same call upstream's PKGBUILD makes.
	dodir /usr/share/${PN}
	cp -a hooks "${ED}"/usr/share/${PN}/ || die

	# --- configuration -----------------------------------------------------
	insinto /etc/${PN}
	newins crates/ai-memory-cli/templates/config.default.toml config.toml

	# The env file is meant to hold API keys (ANTHROPIC_API_KEY, ...), so it
	# is readable by the service account and by nobody else. 0640 root:ai-memory
	# matches what upstream ships (0640) while making the group the one that
	# actually needs to read it.
	newins packaging/env/${PN}.env env
	fowners root:${PN} /etc/${PN}/env
	fperms 0640 /etc/${PN}/env

	# --- state directory ---------------------------------------------------
	# StateDirectory=/StateDirectoryMode= only exist inside systemd. The
	# tmpfiles entry is what creates /var/lib/ai-memory 0750 ai-memory:ai-memory
	# on a non-systemd host too (opentmpfiles/systemd-tmpfiles both read it),
	# and the OpenRC service repeats it in start_pre so the daemon does not
	# depend on tmpfiles having run.
	newtmpfiles packaging/tmpfiles/${PN}.conf ${PN}.conf

	# --- service files -----------------------------------------------------
	# One service per scope, mirroring the two units upstream ships. The
	# OpenRC scripts are installed UNCONDITIONALLY: they cost a systemd user
	# nothing, and gating them would leave someone without systemd no way to
	# run the daemon at all. Only the units are behind USE=systemd.
	newinitd "${FILESDIR}"/${PN}.initd ${PN}
	newconfd "${FILESDIR}"/${PN}.confd ${PN}

	# User scope. newinitd has no user-scope variant, so the script goes in
	# as a plain executable, following sys-apps/xdg-desktop-portal and
	# sci-ml/lemonade-bin.
	exeinto /etc/user/init.d
	newexe "${FILESDIR}"/${PN}-user.initd ${PN}

	if use systemd; then
		systemd_dounit packaging/systemd/${PN}.service
		# Upstream's file is ai-memory-user.service; the user manager looks
		# for ai-memory.service in the user directory, hence the rename.
		systemd_newuserunit packaging/systemd/${PN}-user.service ${PN}.service
	fi
	# packaging/sysusers/ai-memory.conf is deliberately NOT installed: the
	# account comes from acct-user/ai-memory + acct-group/ai-memory.

	# --- shell completions -------------------------------------------------
	# Generated from the binary just built. `ai-memory completions <shell>`
	# renders the same derived clap Command the parser uses, so the scripts
	# cannot drift from the real CLI surface; a checked-in script could.
	# The subcommand takes no config and touches no data directory, so it is
	# safe to run here -- but it is still running a freshly built target
	# binary, which a cross build cannot do.
	if ! tc-is-cross-compiler; then
		local shell
		for shell in bash zsh fish; do
			target/release/${PN} completions ${shell} > "${T}"/${PN}.${shell} \
				|| die "generating ${shell} completions failed"
		done
		newbashcomp "${T}"/${PN}.bash ${PN}
		newzshcomp "${T}"/${PN}.zsh _${PN}
		newfishcomp "${T}"/${PN}.fish ${PN}.fish
	else
		ewarn "Cross-compiling: shell completions were not generated."
	fi
}

pkg_postinst() {
	tmpfiles_process ${PN}.conf

	elog "Start the system-wide server with one of:"
	elog "    rc-service ${PN} start"
	elog "    systemctl enable --now ${PN}.service"
	elog
	elog "Or run it in your own session (data under ~/.local/share/${PN}):"
	elog "    rc-service --user ${PN} start"
	elog "    systemctl --user enable --now ${PN}.service"
	elog
	elog "API keys and other secrets belong in /etc/${PN}/env (0640"
	elog "root:${PN}) for the system service, or ~/.config/${PN}/env for the"
	elog "user one. Server settings live in /etc/${PN}/config.toml."
	elog
	elog "Agent hook scripts are installed under /usr/share/${PN}/hooks."
}
