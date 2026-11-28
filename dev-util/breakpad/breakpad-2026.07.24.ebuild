# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit dot-a autotools

DESCRIPTION="A set of client and server components which implement a crash-reporting system"
HOMEPAGE="https://chromium.googlesource.com/breakpad/breakpad/"
SRC_URI="https://github.com/google/${PN}/archive/refs/tags/v${PV}.tar.gz
	-> ${P}.tar.gz"

LICENSE="BSD BSD-4"
SLOT="0"
KEYWORDS="~amd64"
IUSE="test tools"

# BENTOO-DIVERGENCE: RDEPEND - linux-syscall-support is a runtime dependency too:
# the installed headers include <lss/linux_syscall_support.h> (src_prepare
# rewrites them to it), so a consumer building against a binpkg of breakpad
# failed without it (dev-libs/sentry-native[breakpad], 2026-10-08). ::gentoo
# lists it in DEPEND only.
RDEPEND="
	dev-libs/linux-syscall-support
	net-misc/curl
"
DEPEND="${RDEPEND}
	dev-embedded/libdisasm
"
BDEPEND="test? ( dev-cpp/gtest )"
RESTRICT="!test? ( test )"
REQUIRED_USE="elibc_musl? ( !tools )"

# BENTOO-DIVERGENCE: PATCHES - ::gentoo's gentoo patch rebased to 2026.07.24
# (upstream changed the context of the libcurl_wrapper.h and disassembler_x86.h
# includes); its reinterpret patch is dropped, upstream now uses
# static_cast<...>(nullptr) there; plus gcc16-vtable, which ::gentoo has no
# need for at its version.
PATCHES=(
	"${FILESDIR}"/${PN}-2026.07.24-gentoo.patch
	"${FILESDIR}"/${PN}-2024.02.16-gcc16-vtable.patch
)

src_prepare() {
	default
	sed -i \
		-e 's|"third_party/lss\(.*\)"|<lss\1>|' \
		$(find src -name '*.cc' -o -name '*.h') \
		|| die
	sed -i \
		-e '/includelss/d' \
		-e '/third_party\/curl/d' \
		Makefile.am \
		|| die
	sed -i \
		-e "/AC_INIT/s:0.1:${PVR}:" \
		-e "/AS_VAR_APPEND/d" \
		configure.ac \
		|| die
	sed -i \
		-e 's|reinterpret_cast|static_cast|g' \
		src/processor/minidump_processor_unittest.cc \
		|| die
	eautoreconf
}

src_configure() {
	lto-guarantee-fat
	econf \
		--enable-system-test-libs \
		$(use_enable tools) \
		|| die
}

src_install() {
	default
	strip-lto-bytecode
}
