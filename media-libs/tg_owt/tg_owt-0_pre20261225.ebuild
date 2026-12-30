# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake flag-o-matic

DESCRIPTION="WebRTC build for Telegram"
HOMEPAGE="https://github.com/desktop-app/tg_owt"

# Bumped ahead of ::gentoo (0_pre20261030) for net-im/telegram-desktop 7.5,
# whose tgcalls calls WebRtcOpus_DnnWeightsAreWellFormed (Opus DRED).
# Pinned to the commit telegram-desktop 7.6.0 builds with (prepare.py, 2026-12-25).
TG_OWT_COMMIT="6ead2b16525ec47a88c5fabce5169c5267577df7"
LIBYUV_COMMIT="1e2e3a35993609da1d89ac170b907719d555f4b3"
# New submodule since 0_pre20261030: SFrame end-to-end media encryption,
# always built in (cmake/libsframe.cmake), not packaged in ::gentoo.
SFRAME_COMMIT="6a37f061f4eda0c6594c91ecf99b5ff498c8c124"
# cmake/external.cmake wants libsrtp2>=2.8.0 and falls back to the submodule
# when the system one is older; ::gentoo ships 2.6.0, so build the submodule
# (libSRTP 2.8.3 since b0f60203).
LIBSRTP_COMMIT="64e5ecf17f546428a3ecd23851489a959a8ba0dd"
SRC_URI="https://github.com/desktop-app/tg_owt/archive/${TG_OWT_COMMIT}.tar.gz -> ${P}.tar.gz
	https://distfiles.obentoo.org/libyuv-${LIBYUV_COMMIT}.tar.xz
	https://github.com/cisco/sframe/archive/${SFRAME_COMMIT}.tar.gz -> sframe-${SFRAME_COMMIT}.tar.gz
	https://github.com/cisco/libsrtp/archive/${LIBSRTP_COMMIT}.tar.gz -> libsrtp-${LIBSRTP_COMMIT}.tar.gz"
S="${WORKDIR}/${PN}-${TG_OWT_COMMIT}"
# Upstream libyuv: https://chromium.googlesource.com/libyuv/libyuv
# gitlab.com/chromiumsrc/libyuv answers 403 to archive downloads (2026-12-07),
# so the tarball is `git archive --prefix=libyuv-${LIBYUV_COMMIT}/` of the
# upstream commit, hosted on distfiles.obentoo.org.

LICENSE="BSD"
SLOT="0/${PV##*pre}"
KEYWORDS="~amd64"
IUSE="screencast +X"

# This package's USE flags may change the ABI and require a rebuild of
#  dependent pacakges. As such, one should make sure to depend on
#  media-libs/tg_owt[x=,y=,z=] for any package that uses this.
# Furthermore, the -DNDEBUG preprocessor flag should be defined by any
#  dependent package, failure to do so will change the ABI in the header files.

# Bundled libs:
# - libyuv (no stable versioning, www-client/chromium and media-libs/libvpx bundle it)
# - pffft (no stable versioning, patched)
# - sframe (no releases, Telegram pins a commit)
# - libsrtp (needs >=2.8.0, ::gentoo has 2.6.0)
RDEPEND="
	>=dev-cpp/abseil-cpp-20240722.0:=
	dev-libs/openssl:=
	dev-libs/protobuf:=
	media-libs/dav1d:=
	media-libs/libjpeg-turbo:=
	>=media-libs/libvpx-1.10.0:=
	media-libs/openh264:=
	media-libs/opus
	media-video/ffmpeg:=
	dev-libs/crc32c
	screencast? (
		dev-libs/glib:2
		>=media-video/pipewire-1.0.7:=
	)
	X? (
		x11-libs/libX11
		x11-libs/libXcomposite
		x11-libs/libXdamage
		x11-libs/libXext
		x11-libs/libXfixes
		x11-libs/libXrender
		x11-libs/libXrandr
		x11-libs/libXtst
	)
"
DEPEND="${RDEPEND}
	screencast? (
		media-libs/libglvnd[X]
		media-libs/mesa
		x11-libs/libdrm
	)
"
BDEPEND="
	virtual/pkgconfig
	X? ( x11-base/xorg-proto )
"

src_unpack() {
	default
	mv -T "libyuv-${LIBYUV_COMMIT}" "${S}/src/third_party/libyuv" || die
	mv -T "sframe-${SFRAME_COMMIT}" "${S}/src/third_party/sframe/src" || die
	mv -T "libsrtp-${LIBSRTP_COMMIT}" "${S}/src/third_party/libsrtp" || die
}

src_prepare() {
	# The sources for these aren't available, avoid needing them
	sed -e '/include(cmake\/libcrc32c.cmake)/d' \
		-e '/include(cmake\/libabsl.cmake)/d' -i CMakeLists.txt || die

	# "lol" said the scorpion, "lmao"
	sed -i '/if (BUILD_SHARED_LIBS)/{n;n;s/WARNING/DEBUG/}' CMakeLists.txt || die

	# Shut the CMake 4 QA checker up by removing unused CMakeLists files
	rm src/third_party/libyuv/CMakeLists.txt || die

	cmake_src_prepare
}

src_configure() {
	# Defined by -DCMAKE_BUILD_TYPE=Release, avoids crashes
	# See https://bugs.gentoo.org/754012
	# EAPI 8 still wipes this flag.
	append-cppflags '-DNDEBUG'

	local mycmakeargs=(
		-DTG_OWT_USE_X11=$(usex X)
		-DTG_OWT_USE_PIPEWIRE=$(usex screencast)
	)
	cmake_src_configure
}

src_install() {
	# Since a9aea5d1 upstream installs a trimmed third_party (libyuv, pffft,
	# rnnoise, sframe, libsrtp headers; ~1.4 MB) and base64.h moved to
	# rtc_base/, so ::gentoo's remove-then-copy-back of headers no longer
	# applies: rtc_base/third_party is gone and telegram-desktop includes
	# third_party/libyuv/include from the installed tree.
	cmake_src_install
}
