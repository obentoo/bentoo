# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

RUST_MIN_VER="1.85.0"

inherit cargo flag-o-matic

DESCRIPTION="Spoken language identification from audio in Rust, with a C interface"
HOMEPAGE="https://github.com/dkaraush/tinylid"

# No upstream releases: snapshot pinned to the commit telegram-desktop 7.5.1
# is built against.
GIT_COMMIT="dc720ee2289ff0cbf5959a888294be1b928ac072"
SRC_URI="https://github.com/dkaraush/tinylid/archive/${GIT_COMMIT}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/${PN}-${GIT_COMMIT}"

LICENSE="GPL-3"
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
	append-ldflags -Wl,-soname,libtinylid.so.${PV}
	cargo_src_compile -p tinylid
}

src_test() {
	cargo_src_test -p tinylid
}

src_install() {
	einstalldocs
	newlib.so "$(cargo_target_dir)/libtinylid.so" libtinylid.so.${PV}
	dosym libtinylid.so.${PV} /usr/$(get_libdir)/libtinylid.so
	insinto /usr/include/tinylid
	doins include/tinylid.h
}
