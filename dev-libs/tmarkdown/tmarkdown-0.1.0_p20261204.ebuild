# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

RUST_MIN_VER="1.85.0"

inherit cargo flag-o-matic

DESCRIPTION="cmark-gfm's Markdown parser in safe Rust, with a C interface"
HOMEPAGE="https://github.com/desktop-app/tmarkdown"

# No upstream releases: snapshot pinned to the commit telegram-desktop 7.5.1
# is built against.
GIT_COMMIT="dd7cf4866be733acc1e22becc257143f4720c198"
SRC_URI="https://github.com/desktop-app/tmarkdown/archive/${GIT_COMMIT}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/${PN}-${GIT_COMMIT}"

LICENSE="MIT"
# No stable C ABI upstream: every snapshot is its own subslot.
SLOT="0/${PV}"
KEYWORDS="~amd64"

src_prepare() {
	default
	# Upstream builds a staticlib for tdesktop's single combined Rust archive.
	# Two Rust staticlibs in one binary duplicate the std runtime symbols and
	# telegram-desktop already links one (its widget helper), so ship a shared
	# library instead, as ::gentoo does for gui-libs/tlottie.
	sed -i '/^crate-type/s/=.*/= ["cdylib", "rlib"]/' ffi/Cargo.toml || die
	grep -q '^crate-type = \["cdylib", "rlib"\]' ffi/Cargo.toml || die "crate-type not patched"
}

src_compile() {
	local -Ix LDFLAGS
	append-ldflags -Wl,-soname,libtmarkdown_c.so.${PV}
	cargo_src_compile -p tmarkdown-c
}

src_test() {
	cargo_src_test -p tmarkdown-c
}

src_install() {
	einstalldocs
	newlib.so "$(cargo_target_dir)/libtmarkdown_c.so" libtmarkdown_c.so.${PV}
	dosym libtmarkdown_c.so.${PV} /usr/$(get_libdir)/libtmarkdown_c.so
	insinto /usr/include/tmarkdown
	doins include/tmarkdown.h
}
