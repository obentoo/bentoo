# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# Mirrored from ::gentoo's 1.4.44 to add python3_15, which needs no code
# change, and to build the kde_output_order_v1 Wayland protocol, which
# ::gentoo switches off until upstream MR 2822 lands: here it needs the
# patch, the wayland? dependencies and the cmake switch below. Drop this
# copy once ::gentoo lists python3_15 and enables that protocol.
# BENTOO-DIVERGENCE: IUSE - python3_15 added to PYTHON_COMPAT, nothing else.
# BENTOO-DIVERGENCE: REQUIRED_USE - python3_15 added to PYTHON_COMPAT, nothing else.
# BENTOO-DIVERGENCE: DEPEND - python3_15 in PYTHON_COMPAT; wayland? ( dev-libs/wayland ) for 1.4.44.
# BENTOO-DIVERGENCE: RDEPEND - python3_15 in PYTHON_COMPAT; wayland? ( dev-libs/wayland ) for 1.4.44.
# BENTOO-DIVERGENCE: BDEPEND - wayland? ( protocols + scanner ): 1.4.44 generates protocol code.
# BENTOO-DIVERGENCE: PATCHES - kde-output-order-generated-dir, a 1.4.44 configure fix.
PYTHON_COMPAT=( python3_{11..15} )

MY_P="${PN^}-v${PV}"
inherit cmake flag-o-matic python-single-r1 xdg

DESCRIPTION="A GTK+ RDP, SPICE, VNC and SSH client"
HOMEPAGE="https://remmina.org/"
SRC_URI="https://gitlab.com/Remmina/Remmina/-/archive/v${PV}/${MY_P}.tar.bz2"
S="${WORKDIR}/${MY_P}"

LICENSE="GPL-2+-with-openssl-exception"
SLOT="0"
KEYWORDS="~amd64 ~arm64 ~riscv ~x86"
IUSE="+appindicator crypt cups examples keyring gvnc kwallet nls python spice ssh rdp vnc wayland webkit zeroconf X"

REQUIRED_USE="python? ( ${PYTHON_REQUIRED_USE} ) || ( X wayland )"

COMMON_DEPEND="
	dev-libs/glib:2
	dev-libs/json-glib
	dev-libs/libpcre2
	dev-libs/libsodium:=
	dev-libs/openssl:0=
	x11-libs/gdk-pixbuf
	x11-libs/gtk+:3[X?,wayland?]
	X? (
		x11-libs/libX11
		x11-libs/libxkbfile
	)
	appindicator? ( dev-libs/libayatana-appindicator )
	crypt? ( dev-libs/libgcrypt:0= )
	keyring? ( app-crypt/libsecret )
	gvnc? ( net-libs/gtk-vnc[pulseaudio] )
	kwallet? ( kde-frameworks/kwallet:6 )
	python? ( ${PYTHON_DEPS} )
	rdp? ( >=net-misc/freerdp-3.11.0:3=
		cups? ( net-print/cups:= ) )
	spice? ( net-misc/spice-gtk[gtk3] )
	ssh? ( net-libs/libssh:0=[sftp]
		x11-libs/vte:2.91 )
	vnc? ( net-libs/libvncserver[jpeg] )
	wayland? ( dev-libs/wayland )
	webkit? ( net-libs/webkit-gtk:4.1 )
	zeroconf? ( >=net-dns/avahi-0.8-r2[dbus,gtk] )
"
DEPEND="
	${COMMON_DEPEND}
	spice? ( app-emulation/spice-protocol )
"
RDEPEND="
	${COMMON_DEPEND}
	virtual/freedesktop-icon-theme
"
BDEPEND="
	virtual/pkgconfig
	nls? ( sys-devel/gettext )
	wayland? (
		dev-libs/plasma-wayland-protocols
		dev-util/wayland-scanner
	)
"

DOCS=( AUTHORS CHANGELOG.md README.md THANKS.md )

PATCHES=(
	"${FILESDIR}/${PN}-1.4.40-kf6wallet.patch" # bug 950750; TODO: upstream
	"${FILESDIR}/${PN}-1.4.44-build-without-wayland-MR2840.patch"
	# 1.4.44: the kde_output_order_v1 code generator writes into a directory
	# that does not exist yet and ignores its own failure.
	"${FILESDIR}/${PN}-1.4.44-kde-output-order-generated-dir.patch"
)

pkg_setup() {
	use python && python-single-r1_pkg_setup
}

src_prepare() {
	xdg_environment_reset
	cmake_src_prepare
}

src_configure() {
	# Prevent automagic use of backend-specific macros/symbols
	use wayland || append-cppflags -DGENTOO_GTK_HIDE_WAYLAND
	use X || append-cppflags -DGENTOO_GTK_HIDE_X11

	local mycmakeargs=(
		-DHAVE_LIBAPPINDICATOR=$(usex appindicator ON OFF)
		-DWITH_AVAHI=$(usex zeroconf)
		-DWITH_CUPS=$(usex cups)
		-DWITH_EXAMPLES=$(usex examples)
		-DWITH_FREERDP=$(usex rdp)
		-DWITH_FREERDP3=ON
		-DWITH_GCRYPT=$(usex crypt)
		-DWITH_GETTEXT=$(usex nls)
		-DWITH_GVNC=$(usex gvnc)
		-DWITH_ICON_CACHE=OFF
		-DWITH_KF6WALLET=$(usex kwallet)
		-DWITH_LIBSECRET=$(usex keyring)
		-DWITH_LIBSSH=$(usex ssh)
		-DWITH_LIBVNCSERVER=$(usex vnc)
		-DWITH_PYTHONLIBS=$(usex python ON OFF)
		-DWITH_SPICE=$(usex spice)
		-DWITH_TRANSLATIONS=$(usex nls)
		-DWITH_UPDATE_DESKTOP_DB=OFF
		-DWITH_VTE=$(usex ssh)
		-DWITH_WWW=$(usex webkit)
		-DWITH_X2GO=OFF
		# 1.4.44 turns this on whenever plasma-wayland-protocols happens to be
		# installed (automagic); tie it to USE=wayland, which pulls it in.
		-DENABLE_KDE_OUTPUT_ORDER_V1=$(usex wayland)
		# when this feature is stable, add python eclass usage to optionally enable
		-DWITH_PYTHON=OFF
	)
	cmake_src_configure
}
