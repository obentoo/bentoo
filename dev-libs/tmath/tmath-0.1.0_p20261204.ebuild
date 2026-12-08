# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

RUST_MIN_VER="1.85.0"

inherit cargo flag-o-matic

DESCRIPTION="LaTeX math layout in safe Rust (a port of MicroTeX), with a C interface"
HOMEPAGE="https://github.com/desktop-app/tmath"

# No upstream releases: snapshot pinned to the commit telegram-desktop 7.5.1
# is built against.
GIT_COMMIT="07d318749f99f6fb876d94191fb816595eb32eb3"
SRC_URI="https://github.com/desktop-app/tmath/archive/${GIT_COMMIT}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/${PN}-${GIT_COMMIT}"

LICENSE="MIT OFL-1.1 TeX TeX-other-free"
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
	append-ldflags -Wl,-soname,libtmath_c.so.${PV}
	cargo_src_compile -p tmath-c
}

src_test() {
	cargo_src_test -p tmath-c
}

src_install() {
	einstalldocs
	newlib.so "$(cargo_target_dir)/libtmath_c.so" libtmath_c.so.${PV}
	dosym libtmath_c.so.${PV} /usr/$(get_libdir)/libtmath_c.so
	insinto /usr/include/tmath
	doins include/tmath.h
	# The Qt replay and its TeX fonts are compiled by the consumer
	# (telegram-desktop cmake/external/tmath), next to the header.
	doins -r replay/.
}
