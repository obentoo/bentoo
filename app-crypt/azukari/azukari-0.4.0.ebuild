# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
	adler2@2.0.1
	aes@0.9.4
	android_system_properties@0.1.7
	arrayvec@0.7.9
	autocfg@1.5.1
	base64@0.22.1
	base64@0.23.1
	bitflags@2.13.2
	blake2b_simd@1.0.5
	block-buffer@0.12.1
	block-modes@0.9.1
	block-padding@0.4.2
	bumpalo@3.20.4
	byteorder@1.5.1
	cbc@0.2.1
	cc@1.15.0
	cfg-if@1.0.5
	chacha20@0.10.2
	chrono@0.4.46
	cipher@0.5.2
	cmov@0.5.4
	const-oid@0.10.3
	constant_time_eq@0.4.2
	core-foundation-sys@0.8.7
	cpubits@0.1.1
	cpufeatures@0.3.1
	crc32fast@1.5.6
	crossbeam-utils@0.8.23
	crypto-common@0.2.2
	ctutils@0.4.8
	digest@0.11.3
	equivalent@1.0.3
	errno@0.3.15
	find-msvc-tools@0.1.18
	flate2@1.1.11
	futures-core@0.3.34
	futures-task@0.3.34
	futures-util@0.3.34
	getrandom@0.4.3
	hashbrown@0.17.2
	hex-literal@1.1.0
	hex@0.4.3
	hmac@0.13.0
	hybrid-array@0.4.15
	iana-time-zone-haiku@0.1.2
	iana-time-zone@0.1.65
	indexmap@2.15.0
	inout@0.2.6
	itoa@1.0.19
	js-sys@0.3.107
	keepass@0.18.9
	libc@0.2.191
	linux-raw-sys@0.12.1
	log@0.4.35
	memchr@2.8.3
	miniz_oxide@0.9.1
	num-traits@0.2.19
	pin-project-lite@0.2.19
	proc-macro2@1.0.107
	quick-xml@0.42.0
	quote@1.0.47
	r-efi@6.0.0
	rust-argon2@3.0.0
	rustix@1.1.6
	rustversion@1.0.23
	salsa20@0.11.0
	secrecy@0.10.3
	serde@1.0.230
	serde_core@1.0.230
	serde_derive@1.0.230
	serde_json@1.0.157
	sha2@0.11.1
	shlex@2.0.1
	simd-adler32@0.3.10
	slab@0.4.12
	syn@2.0.119
	syn@3.0.10
	thiserror-impl@2.0.21
	thiserror@2.0.21
	twofish@0.8.0
	typenum@1.20.1
	unicode-ident@1.0.27
	uuid@1.29.3
	wasm-bindgen-macro-support@0.2.130
	wasm-bindgen-macro@0.2.130
	wasm-bindgen-shared@0.2.130
	wasm-bindgen@0.2.130
	windows-core@0.62.2
	windows-implement@0.60.2
	windows-interface@0.59.3
	windows-link@0.2.1
	windows-result@0.4.1
	windows-strings@0.5.1
	windows-sys@0.61.2
	zeroize@1.9.2
	zeroize_derive@1.5.0
	zlib-rs@0.6.10
	zmij@1.0.23
"

# Cargo.toml: edition 2024, rust-version 1.95.
RUST_MIN_VER="1.95"

inherit cargo optfeature

DESCRIPTION="Keep secrets in KeePass files and hand each to an approved command only"
HOMEPAGE="https://github.com/zeo-workspace/azukari"
SRC_URI="
	https://github.com/zeo-workspace/azukari/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	${CARGO_CRATE_URIS}
"

LICENSE="Apache-2.0"
# Dependent crate licenses
LICENSE+="
	MIT Unicode-3.0 ZLIB
	|| ( Apache-2.0 CC0-1.0 MIT-0 )
"
SLOT="0"
KEYWORDS="~amd64"
IUSE="test"
RESTRICT="!test? ( test )"

# Nothing at run time: the safe is a KeePass file that azukari reads and writes
# by itself, and a terminal is enough to use it. What a desktop adds is optional:
# see pkg_postinst.
#
# The blockers: a Zeo older than 0.68.0 writes secret://SERVICE/ACCOUNT, which
# azukari 0.4 no longer reads, so its MCP servers and jails would not start.
RDEPEND="
	!<app-editors/zeo-0.68.0
	!<app-editors/zeo-bin-0.68.0
"
# tests/agent.rs starts a private dbus-daemon and watches it with dbus-monitor.
BDEPEND="test? ( sys-apps/dbus )"

DOCS=( README.md CHANGELOG.md SECURITY.md )

src_prepare() {
	default

	# [profile.release] sets strip = true. The eclass passes -C strip=none in
	# RUSTFLAGS, but sys-apps/ai-jail and app-misc/zeo-systray still received
	# pre-stripped binaries from the same profile setting, which trips the
	# pre-stripped QA check and leaves FEATURES=splitdebug with empty debug
	# files. Dropping it at the source lets Portage strip, rather than
	# silencing the check with QA_PRESTRIPPED.
	grep -qx 'strip = true' Cargo.toml \
		|| die "Cargo.toml no longer sets strip = true; drop this sed"
	sed -i '/^strip = true$/d' Cargo.toml || die
}

src_test() {
	# Upstream's suite (Makefile `test`) builds with test-support, which adds
	# the azukari-memstore launcher the exec and leak tests drive. The release
	# build in src_compile never enables it, so that binary is not installed.
	cargo_src_test --features test-support
}

src_install() {
	# Only azukari. azukari-memstore is a test fixture (required-features =
	# test-support) and must never reach a system.
	dobin "$(cargo_target_dir)"/${PN}
	einstalldocs
}

pkg_postinst() {
	# Run by path, when azukari has something to show. Without them it is asked in
	# the terminal (azukari tui).
	optfeature "asking in a window on KDE Plasma" \
		"dev-qt/qtdeclarative:6 kde-frameworks/kirigami:6 kde-plasma/layer-shell-qt app-crypt/pinentry[qt6]"
	optfeature "asking in a window on GNOME and other GTK desktops" \
		"dev-libs/gjs gui-libs/gtk:4[introspection] app-crypt/pinentry[gtk]"
	optfeature "closing the safe when the screen locks or the machine sleeps" sys-apps/dbus
	# The files are plain KeePass (KDBX 4). Any KeePass program opens them.
	optfeature "opening the safe in a program of its own" app-admin/keepassxc
	optfeature "moving the secret:// references of azukari 0.3 out of a keyring" app-crypt/libsecret

	local old
	for old in ${REPLACING_VERSIONS}; do
		ver_test "${old}" -lt 0.4.0 || continue
		elog "azukari 0.4 no longer reads secret:// references nor any keyring."
		elog "Run 'azukari lock' once, so that the old background process ends, and then"
		elog "'azukari import --apply FILE' on each file that still has such a reference."
		elog "CHANGELOG.md, under 0.4.0, says what else changes."
		break
	done
}
