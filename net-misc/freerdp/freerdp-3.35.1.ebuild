# Copyright 2011-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# ::gentoo's 3.34.2 bumped to 3.35.1, carried ahead of ::gentoo for
# GHSA-j42h-58pj-5pfj. Drop this copy once ::gentoo ships >=3.35.1.
# BENTOO-DIVERGENCE: KEYWORDS - ~amd64 only: a bump past ::gentoo is no longer a mirror, so it follows the overlay baseline (amd64, x86-64-v3).
inherit cmake flag-o-matic

if [[ ${PV} == *9999 ]]; then
	inherit git-r3
	EGIT_REPO_URI="https://github.com/FreeRDP/FreeRDP.git"
	case ${PV} in
		2.*) EGIT_BRANCH="stable-2.0";;
	esac
else
	inherit verify-sig
	MY_P=${P/_/-}
	S="${WORKDIR}/${MY_P}"
	SRC_URI="https://pub.freerdp.com/releases/${MY_P}.tar.gz
		verify-sig? ( https://pub.freerdp.com/releases/${MY_P}.tar.gz.asc )"
	KEYWORDS="~amd64"
	BDEPEND="verify-sig? ( sec-keys/openpgp-keys-akallabeth )"
	VERIFY_SIG_OPENPGP_KEY_PATH="/usr/share/openpgp-keys/akallabeth.asc"
fi

DESCRIPTION="Free implementation of the Remote Desktop Protocol"
HOMEPAGE="https://www.freerdp.com/"

LICENSE="Apache-2.0"
SLOT="3"
IUSE="
	aad alsa camera cpu_flags_arm_neon +client cups debug +ffmpeg +fuse
	gstreamer +icu jpeg kerberos openh264 png pulseaudio remoteguard sdl server
	smartcard systemd test usb valgrind wayland webauthn webp winpr-tools X
	xinerama xv
"
REQUIRED_USE="remoteguard? ( kerberos )"
RESTRICT="!test? ( test )"

BDEPEND+="
	virtual/pkgconfig
	app-text/docbook-xsl-stylesheets
	dev-libs/libxslt
"
COMMON_DEPEND="
	dev-libs/openssl:0=
	virtual/zlib:=
	aad? ( dev-libs/cJSON )
	alsa? ( media-libs/alsa-lib )
	client? (
		camera? ( media-libs/libv4l )
		remoteguard? ( app-crypt/mit-krb5 )
		sdl? (
			media-libs/libsdl3
			media-libs/sdl3-ttf
		)
		wayland? (
			dev-libs/wayland
			x11-libs/libxkbcommon
		)
		webauthn? (
			dev-libs/libcbor
			dev-libs/libfido2
		)
	)
	cups? ( net-print/cups )
	usb? (
		virtual/libudev:0=
		sys-apps/util-linux:0=
		dev-libs/dbus-glib:0=
		virtual/libusb:1=
	)
	X? (
		x11-libs/libXcursor
		x11-libs/libXext
		x11-libs/libXi
		x11-libs/libXrender
		xinerama? ( x11-libs/libXinerama )
		xv? ( x11-libs/libXv )
	)
	ffmpeg? ( media-video/ffmpeg:0= )
	!ffmpeg? (
		x11-libs/cairo:0=
	)
	fuse? ( sys-fs/fuse:3= )
	gstreamer? (
		media-libs/gstreamer:1.0
		media-libs/gst-plugins-base:1.0
		X? ( x11-libs/libXrandr )
	)
	icu? ( dev-libs/icu:0= )
	jpeg? ( media-libs/libjpeg-turbo:0= )
	kerberos? ( virtual/krb5 )
	openh264? ( media-libs/openh264:0= )
	png? ( media-libs/libpng:0= )
	pulseaudio? ( media-libs/libpulse )
	server? (
		X? (
			x11-libs/libXcursor
			x11-libs/libXdamage
			x11-libs/libXext
			x11-libs/libXfixes
			x11-libs/libXrandr
			x11-libs/libXtst
			xinerama? ( x11-libs/libXinerama )
		)
	)
	smartcard? ( sys-apps/pcsc-lite )
	systemd? ( sys-apps/systemd:0= )
	webp? ( media-libs/libwebp:0= )
	X? (
		x11-libs/libX11
		x11-libs/libxkbfile
	)
"
DEPEND="${COMMON_DEPEND}
	test? (
		ffmpeg? ( media-video/ffmpeg:0[x264(-)] )
	)
	valgrind? ( dev-debug/valgrind )
"
RDEPEND="${COMMON_DEPEND}
	!net-misc/freerdp:0
	client? ( !net-misc/freerdp:2[client] )
	server? ( !net-misc/freerdp:2[server] )
	smartcard? ( app-crypt/p11-kit )
"

PATCHES=(
	"${FILESDIR}/${P}-rdpear-krb5-link-order.patch"
)

option() {
	usex "$1" ON OFF
}

option_client() {
	if use client; then
		option "$1"
	else
		echo OFF
	fi
}

src_configure() {
	use debug || append-cppflags -DNDEBUG
	local mycmakeargs=(
		-Wno-dev

		-DBUILD_TESTING=$(option test)

		# https://bugs.gentoo.org/927037
		-DCMAKE_INTERPROCEDURAL_OPTIMIZATION=OFF

		-DCHANNEL_RDPECAM_CLIENT=$(option_client camera)
		# These two camera backends default to ON and are probed automagically.
		-DWITH_RDPECAM_GSTREAMER=$(option gstreamer)
		-DWITH_RDPECAM_MOVIE=$(option ffmpeg)
		-DCHANNEL_RDPEAR=$(option remoteguard)
		# 3.35.0: the per-user lsa4posix daemon is off upstream; without it
		# rdpear must keep answering the calls in process.
		-DWITH_LSA4POSIX=OFF
		-DWITH_RDPEAR_INPROC_FALLBACK=ON
		-DCHANNEL_RDPEWA=$(option webauthn)
		-DCHANNEL_URBDRC=$(option usb)

		-DWINPR_UTILS_IMAGE_JPEG=$(option jpeg)
		-DWINPR_UTILS_IMAGE_PNG=$(option png)
		-DWINPR_UTILS_IMAGE_WEBP=$(option webp)

		-DWITH_AAD=$(option aad)
		-DWITH_ALSA=$(option alsa)
		-DWITH_CCACHE=OFF
		-DWITH_CLIENT=$(option client)
		-DWITH_CLIENT_SDL2=OFF
		-DWITH_CLIENT_SDL3=$(option_client sdl)
		-DWITH_SAMPLE=OFF
		-DWITH_CUPS=$(option cups)
		-DWITH_DEBUG_ALL=$(option debug)
		-DWITH_VERBOSE_WINPR_ASSERT=$(option debug)
		-DWITH_MANPAGES=ON
		-DWITH_FFMPEG=$(option ffmpeg)
		-DWITH_FREERDP_DEPRECATED_COMMANDLINE=ON
		-DWITH_SWSCALE=$(option ffmpeg)
		-DWITH_CAIRO=$(option !ffmpeg)
		-DWITH_DSP_FFMPEG=$(option ffmpeg)
		-DWITH_FUSE=$(option fuse)
		-DWITH_GSTREAMER_1_0=$(option gstreamer)
		-DWITH_JPEG=$(option jpeg)
		-DWITH_KRB5=$(option kerberos)
		-DWITH_NEON=$(option cpu_flags_arm_neon)
		-DWITH_OPENH264=$(option openh264)
		-DWITH_OSS=OFF
		-DWITH_PCSC=$(option smartcard)
		-DWITH_PKCS11=$(option smartcard)
		-DWITH_PULSE=$(option pulseaudio)
		# Experimental and off upstream: UDP transport, AV2, SDL3 audio.
		-DWITH_RDPEUDP=OFF
		-DWITH_GFX_AV2=OFF
		-DWITH_SDL_AUDIO=OFF
		-DWITH_SERVER=$(option server)
		# The Mutter backend needs libsystemd, pipewire and libei.
		-DWITH_SHADOW_X11=ON
		-DWITH_SHADOW_MUTTER=OFF
		-DWITH_LIBSYSTEMD=$(option systemd)
		-DWITH_UNICODE_BUILTIN=$(option !icu)
		-DWITH_VALGRIND_MEMCHECK=$(option valgrind)
		-DWITH_X11=$(option X)
		-DWITH_XINERAMA=$(option xinerama)
		-DWITH_XV=$(option xv)
		-DWITH_WAYLAND=$(option_client wayland)
		-DWITH_WEBVIEW=OFF
		-DWITH_WINPR_TOOLS=$(option winpr-tools)
	)
	cmake_src_configure
}

src_test() {
	# TestBacktrace: bug 930636
	# TestSynchCritical, TestSynchMultipleThreads: bug 951301
	local CMAKE_SKIP_TESTS=( TestBacktrace TestSynchCritical TestSynchMultipleThreads )
	if has network-sandbox ${FEATURES}; then
		CMAKE_SKIP_TESTS+=( TestConnect )
	fi
	cmake_src_test
}

src_install() {
	cmake_src_install
	mv "${ED}"/usr/share/man/man7/wlog{,3}.7 || die
}
