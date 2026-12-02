# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8
PYTHON_REQ_USE="xml(+)"
# BENTOO-DIVERGENCE: KEYWORDS - ~amd64 only: a bump past ::gentoo is no longer a mirror,
# so it follows the overlay baseline (amd64, x86-64-v3).
# BENTOO-DIVERGENCE: BDEPEND - python3_15 added to PYTHON_COMPAT, nothing else.
PYTHON_COMPAT=( python3_{12..15} )
USE_RUBY="ruby32 ruby33 ruby34 ruby40"

inherit check-reqs flag-o-matic gnome2 optfeature python-any-r1 ruby-single toolchain-funcs cmake

MY_P="webkitgtk-${PV}"
DESCRIPTION="Open source web browser engine"
HOMEPAGE="https://www.webkitgtk.org"
SRC_URI="https://www.webkitgtk.org/releases/${MY_P}.tar.xz"

S="${WORKDIR}/${MY_P}"

LICENSE="LGPL-2+ BSD"
SLOT="6/0" # soname version of libwebkit2gtk-6.0
KEYWORDS="~amd64"

# BENTOO-DIVERGENCE: IUSE - "webdriver", which ::gentoo does not expose at all:
# it hardcodes -DENABLE_WEBDRIVER=OFF in BOTH slots, so the WebKitWebDriver
# binary is simply unavailable there. It is the W3C automation endpoint, needed
# by anything driving WebKit the way chromedriver drives Chrome.
#
# The reason ::gentoo turns it off rather than choosing a slot is that the
# binary has one fixed path, so two slots shipping it would collide at merge.
# This overlay makes it a flag and resolves the collision with the cross-slot
# blocker below, which lets the user pick the slot instead of losing the feature.
#
# 2.54.0: ::gentoo additionally annotated the :6 hardcode with "build failure
# otherwise in 2.54.0". That failure did not reproduce here: ENABLE_WEBDRIVER
# only adds Source/WebDriver (Source/CMakeLists.txt), and OptionsGTK.cmake keeps
# every WEBDRIVER_*_INTERACTIONS option ON regardless, precisely so the rest of
# the tree is identical either way. A GTK4 build of the WebKitWebDriver target
# on 2.54.0 compiled and linked clean (1368/1368) and the binary runs.
IUSE="aqua avif cpu_flags_x86_sse cpu_flags_x86_sse2 custom-cflags examples gamepad keyring +gstreamer +introspection pdf jpegxl +jumbo-build lcms seccomp spell systemd wayland +webdriver X"
REQUIRED_USE="|| ( aqua wayland X )"

# Tests do not run when built from tarballs
# https://bugs.webkit.org/show_bug.cgi?id=215986
RESTRICT="test"

# Dependencies can be found in Source/cmake/OptionsGTK.cmake.
#
# * Missing WebRTC support, but ENABLE_WEB_RTC is experimental upstream.
#
# * media-libs/mesa dep is for libgbm
#
# * >=gst-plugins-opus-1.14.4-r1 for opusparse (required by MSE)
#
# * TODO: gst-plugins-base[X] is only needed when build configuration ends up
#         with GLX set, but that's a bit automagic too to fix
#
# * at-spi2-core (atspi-2.pc) is checked at build time, but not linked
#   to in the gtk4 SLOT - is it an upstream check bug and only gtk-4.14
#   a11y support is used?
#
# * Support for x11-libs/cairo was supposedly removed in 2.54.0, but
#   it's still linked (https://codeberg.org/gentoo/gentoo/pulls/2450)
#
# * dev-util/sysprof-capture is disabled because it was a new dependency in 2.46
#   and we don't need any more new problems.
#
RDEPEND="
	app-accessibility/at-spi2-core:2
	dev-db/sqlite:3
	dev-libs/expat
	dev-libs/glib:2
	dev-libs/hyphen
	dev-libs/icu:=
	dev-libs/libgcrypt:0=
	dev-libs/libtasn1:=
	dev-libs/libxml2:2=
	dev-libs/libxslt
	>=gui-libs/gtk-4.14.0:4[aqua?,introspection?,wayland?,X?]
	media-libs/fontconfig:1.0
	media-libs/freetype:2
	media-libs/harfbuzz:=[icu(+)]
	media-libs/libjpeg-turbo:0=
	media-libs/libepoxy[egl(+)]
	media-libs/libglvnd
	media-libs/libpng:0=
	media-libs/libwebp:=
	media-libs/mesa[opengl]
	media-libs/svt-av1
	media-libs/woff2
	net-libs/libsoup:3.0[introspection?]
	virtual/zlib:=
	x11-libs/cairo[X?]
	x11-libs/libdrm
	avif? ( media-libs/libavif:= )
	gamepad? ( dev-libs/libmanette )
	gstreamer? (
		media-libs/gstreamer:1.0
		media-libs/gst-plugins-base:1.0[egl,opengl,X?]
		media-plugins/gst-plugins-opus:1.0
		media-libs/gst-plugins-bad:1.0
	)
	introspection? ( >=dev-libs/gobject-introspection-1.82.0-r2:= )
	jpegxl? ( media-libs/libjxl:= )
	keyring? ( app-crypt/libsecret )
	lcms? ( media-libs/lcms:2 )
	seccomp? (
		sys-apps/bubblewrap
		sys-libs/libseccomp
		sys-apps/xdg-dbus-proxy
	)
	spell? ( app-text/enchant:2 )
	systemd? ( sys-apps/systemd:= )
	X? ( x11-libs/libX11 )
	wayland? (
		dev-libs/wayland
		dev-libs/wayland-protocols
	)
	webdriver? ( !net-libs/webkit-gtk:4.1[webdriver] )
"
# BENTOO-DIVERGENCE: DEPEND - the cross-slot "!net-libs/webkit-gtk:<other>[webdriver]"
# blocker inside the dependency string below.
# BENTOO-DIVERGENCE: RDEPEND - the same atom. Both exist only because USE=webdriver
# can be on in one slot at a time; ::gentoo has neither, because it never builds
# the binary in either slot.
#
# NOTE FOR WHOEVER EDITS THIS NEXT: these two lines live OUTSIDE the DEPEND
# string on purpose. A "#" inside DEPEND="..." is not a comment -- it is content,
# and portage parses it as a package atom. Putting them inside made both depsets
# unparseable ("invalid package atom: '#'") while still looking fine to bash -n.
DEPEND="${RDEPEND}"
# Need real bison, not yacc
BDEPEND="
	${PYTHON_DEPS}
	${RUBY_DEPS}
	app-accessibility/at-spi2-core
	dev-lang/perl
	>=dev-util/gdbus-codegen-2.80.5-r1
	dev-util/glib-utils
	dev-util/gperf
	dev-util/unifdef
	sys-devel/bison
	sys-devel/gettext
	virtual/pkgconfig
	wayland? ( dev-util/wayland-scanner )
"

CHECKREQS_DISK_BUILD="18G" # and even this might not be enough, bug #417307

PATCHES=(
	# https://bugs.gentoo.org/938162, see also mycmakeargs
	"${FILESDIR}"/2.48.3-fix-ftbfs-riscv64.patch
	"${FILESDIR}"/2.50.4-disable-native-simd-on-riscv.patch
	"${FILESDIR}"/2.50.4-prefer-pthread.patch
	# BENTOO-DIVERGENCE: PATCHES - a 2.52.5 refresh of ::gentoo's
	# 2.50.5-EventTarget-gcc16.patch (bug 970412), which they dropped at
	# 2.52.5 and we did not. The refresh drops the patch's second hunk:
	# upstream added that include itself at 2.52.5, and eapply runs
	# `patch -f`, which would force a duplicate rather than skip it. The
	# first hunk still applies clean, so the redundant forward declaration
	# gcc16 objects to is still there. Full reasoning in the patch header.
	"${FILESDIR}"/2.52.5-EventTarget-gcc16.patch
	"${FILESDIR}"/2.52.1-documentloader-eventloop-h.patch
	"${FILESDIR}"/2.52.3-disable-nvidia-dmabuf.patch
	# https://bugs.gentoo.org/730044 -- x86 without SSE2
	"${FILESDIR}"/2.52.6-no-sse2.patch
	# Synced from ::gentoo 2.54.3-r410/-r600 (32-bit and no-touch build fixes).
	"${FILESDIR}"/2.54.2-fix-no-touch-build.patch
	"${FILESDIR}"/2.54.2-fix-32bit-builds.patch
	"${FILESDIR}"/2.54.2-fix-ftbfs-32bit.patch
	# 2.54.3-fix-gtk-builds.patch (WebKitWebViewBase.cpp "auto&" -> "auto") is
	# upstream in 2.54.4, so it is no longer applied here.
)

pkg_pretend() {
	if [[ ${MERGE_TYPE} != "binary" ]] ; then
		if is-flagq "-g*" && ! is-flagq "-g*0" ; then
			einfo "Checking for sufficient disk space to build ${PN} with debugging CFLAGS"
			check-reqs_pkg_pretend
		fi
	fi
}

pkg_setup() {
	if [[ ${MERGE_TYPE} != "binary" ]] && is-flagq "-g*" && ! is-flagq "-g*0" ; then
		check-reqs_pkg_setup
	fi

	python-any-r1_pkg_setup
}

src_prepare() {
	# use cmake_prepare as it doesn't eapply ${PATCHES[@]}
	cmake_prepare
	gnome2_src_prepare

	# We don't want -Werror for gobject-introspection (bug #947761)
	sed -i -e "s:--warn-error::" Source/cmake/FindGI.cmake || die
}

src_configure() {
	# Respect CC, otherwise fails on prefix #395875
	tc-export CC

	if use custom-cflags; then
		# Bug 641398
		append-cppflags -DRELEASE_WITHOUT_OPTIMIZATIONS
	else
		# ODR violations, bug 915230.
		# https://bugs.webkit.org/show_bug.cgi?id=233007
		filter-lto

		# Bug 965483
		if is-flagq '-g?(gdb)?([2-9])'; then
			replace-flags '-g?(gdb)?([2-9])' -g1
			ewarn "-g2+/-ggdb* *FLAGS replaced with -g1"
		fi
	fi

	# It does not compile on alpha without this in LDFLAGS
	# https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=648761
	use alpha && append-ldflags "-Wl,--no-relax"

	# Sigbuses on SPARC with mcpu and co., bug #???
	use sparc && filter-flags "-mvis"

	# https://bugs.webkit.org/show_bug.cgi?id=42070 , #301634
	use ppc64 && append-flags "-mminimal-toc"

	# Try to use less memory, bug #469942 (see Fedora .spec for reference)
	append-ldflags $(test-flags-CCLD "-Wl,--no-keep-memory")

	# Ruby situation is a bit complicated. See bug 513888
	local rubyimpl
	local ruby_interpreter=""
	local RUBY
	for rubyimpl in ${USE_RUBY}; do
		if has_version -b "virtual/rubygems[ruby_targets_${rubyimpl}(-)]"; then
			RUBY="$(type -P ${rubyimpl})"
			ruby_interpreter="-DRUBY_EXECUTABLE=${RUBY}"
		fi
	done
	# This will rarely occur. Only a couple of corner cases could lead us to
	# that failure. See bug 513888
	[[ -z ${ruby_interpreter} ]] && die "No suitable ruby interpreter found"
	# JavaScriptCore/Scripts/postprocess-asm invokes another Ruby script directly
	# so it doesn't respect RUBY_EXECUTABLE, bug #771744.
	sed -i -e "s:#!/usr/bin/env ruby:#!${RUBY}:" $(grep -rl "/usr/bin/env ruby" Source/JavaScriptCore || die) || die

	# TODO: Check Web Audio support
	# should somehow let user select between them?
	local mycmakeargs=(
		-DPython_EXECUTABLE="${PYTHON}"
		${ruby_interpreter}
		# If bubblewrap[suid] then portage makes it go-r and cmake find_program fails with that
		-DBWRAP_EXECUTABLE:FILEPATH="${EPREFIX}"/usr/bin/bwrap
		-DDBUS_PROXY_EXECUTABLE:FILEPATH="${EPREFIX}"/usr/bin/xdg-dbus-proxy
		-DPORT=GTK
		# Source/cmake/WebKitFeatures.cmake
		-DENABLE_API_TESTS=OFF
		-DENABLE_BUBBLEWRAP_SANDBOX=$(usex seccomp)
		-DENABLE_DRAG_SUPPORT=ON
		-DENABLE_GAMEPAD=$(usex gamepad)
		-DENABLE_GEOLOCATION=ON # Runtime optional (talks over dbus service)
		-DENABLE_MINIBROWSER=$(usex examples)
		-DENABLE_PDFJS=$(usex pdf)
		-DENABLE_SPEECH_SYNTHESIS=OFF
		-DENABLE_SPELLCHECK=$(usex spell)
		-DENABLE_TOUCH_EVENTS=ON
		-DENABLE_UNIFIED_BUILDS=$(usex jumbo-build)
		-DENABLE_VIDEO=$(usex gstreamer)
		-DENABLE_WEB_AUDIO=$(usex gstreamer)
		-DENABLE_WEB_CODECS=$(usex gstreamer) # https://bugs.webkit.org/show_bug.cgi?id=269147
		# WebKitWebDriver is an automation tool to control the browser via the
		# W3C WebDriver API. Only one installed SLOT may ship the binary,
		# enforced by the cross-SLOT [webdriver] blocker in RDEPEND.
		-DENABLE_WEBDRIVER=$(usex webdriver ON OFF)
		-DENABLE_WEBGL=ON
		-DUSE_AVIF=$(usex avif)
		# Source/cmake/GStreamerDependencies.cmake
		-DENABLE_MEDIA_TELEMETRY=OFF
		-DUSE_GSTREAMER=$(usex gstreamer)
		-DUSE_GSTREAMER_WEBRTC=OFF # https://bugs.webkit.org/show_bug.cgi?id=235885
		# Source/cmake/OptionsGTK.cmake
		-DENABLE_DOCUMENTATION=OFF
		-DENABLE_INTROSPECTION=$(usex introspection)
		-DENABLE_JOURNALD_LOG=$(usex systemd)
		-DENABLE_QUARTZ_TARGET=$(usex aqua)
		-DENABLE_WAYLAND_TARGET=$(usex wayland)
		-DENABLE_X11_TARGET=$(usex X)
		-DUSE_GBM=ON
		-DUSE_GTK4=ON # webkit2gtk-6.0
		-DUSE_JPEGXL=$(usex jpegxl)
		-DUSE_LCMS=$(usex lcms)
		-DUSE_LIBBACKTRACE=OFF
		-DUSE_LIBDRM=ON
		-DUSE_LIBHYPHEN=ON
		-DUSE_LIBSECRET=$(usex keyring)
		-DUSE_SYSPROF_CAPTURE=OFF
		-DUSE_WOFF2=ON
	)

	# Do our best to support x86 machines lacking SSE,
	# https://bugs.gentoo.org/730044
	if use x86; then
		if use cpu_flags_x86_sse2; then
			# These are normally added by the build system, but our
			# patch changes the way an x86 CPU is detected, bypassing
			# that addition.
			append-flags "-msse2 -mfpmath=sse"
		elif use cpu_flags_x86_sse; then
			# If you have SSE1 but not SSE2, these are needed to
			# avoid static_assert failures.
			append-flags "-msse -mfpmath=sse"
		else
			# Neither? This is reportedly crashy, but better than
			# nothing if you really don't have the hardware.
			mycmakeargs+=( -DENABLE_WEBGL=OFF )
			append-cppflags -DSKCMS_HAS_MUSTTAIL=0
		fi
	fi

	if use riscv || use ppc64; then
		# https://bugs.gentoo.org/970556
		# https://bugs.webkit.org/show_bug.cgi?id=305745
		append-cppflags -DSKCMS_HAS_MUSTTAIL=0
	fi

	if use riscv; then
		# Workaround for bug 938162 (upstream bug 271371).
		mycmakeargs+=(
			-DENABLE_WEBASSEMBLY=OFF
		)
	fi

	# https://bugs.gentoo.org/761238
	append-cppflags -DNDEBUG

	WK_USE_CCACHE=NO cmake_src_configure
}

src_install() {
	cmake_src_install

	insinto /usr/share/gtk-doc/html
	# This will install API docs specific to webkit2gtk-6.0
	doins -r "${S}"/Documentation/{jsc-glib,webkitgtk,webkitgtk-web-process-extension}-6.0
}

pkg_postinst() {
	optfeature "geolocation service (used at runtime if available)" "app-misc/geoclue"
	optfeature "Common Multimedia codecs" "media-plugins/gst-plugins-meta"
	optfeature "VAAPI encoding support" "media-libs/gst-plugins-bad[vaapi]"
	optfeature "MPEG-DASH support" "media-plugins/gst-plugins-dash"
	optfeature "HTTP live streaming (HLS) support" "media-plugins/gst-plugins-hls"
}
