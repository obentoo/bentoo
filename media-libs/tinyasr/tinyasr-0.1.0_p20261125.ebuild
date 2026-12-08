# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

RUST_MIN_VER="1.85.0"

inherit cargo flag-o-matic

DESCRIPTION="On-device speech recognition library in Rust, with a C interface"
HOMEPAGE="https://github.com/dkaraush/tinyasr"

# No upstream releases: snapshot pinned to the commit telegram-desktop 7.5.1
# is built against.
GIT_COMMIT="e034289132667fa8e87dd8d474a4dc59d447b2dc"
SRC_URI="https://github.com/dkaraush/tinyasr/archive/${GIT_COMMIT}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/${PN}-${GIT_COMMIT}"

LICENSE="GPL-3+"
# No stable C ABI upstream: every snapshot is its own subslot.
SLOT="0/${PV}"
KEYWORDS="~amd64"

src_prepare() {
	default
	# Upstream builds a staticlib for tdesktop's single combined Rust archive.
	# Two Rust staticlibs in one binary duplicate the std runtime symbols and
	# telegram-desktop already links one (its widget helper), so ship a shared
	# library instead, as ::gentoo does for gui-libs/tlottie.
	sed -i '/^crate-type/s/=.*/= ["cdylib", "rlib"]/' Cargo.toml || die
	grep -q '^crate-type = \["cdylib", "rlib"\]' Cargo.toml || die "crate-type not patched"
}

src_configure() {
	local myfeatures=(
		c-api
	)
	cargo_src_configure
}

src_compile() {
	local -Ix LDFLAGS
	append-ldflags -Wl,-soname,libtinyasr.so.${PV}
	cargo_src_compile -p tinyasr
}

src_test() {
	cargo_src_test -p tinyasr
}

src_install() {
	einstalldocs
	newlib.so "$(cargo_target_dir)/libtinyasr.so" libtinyasr.so.${PV}
	dosym libtinyasr.so.${PV} /usr/$(get_libdir)/libtinyasr.so
	insinto /usr/include/tinyasr
	doins include/tinyasr.h
}
