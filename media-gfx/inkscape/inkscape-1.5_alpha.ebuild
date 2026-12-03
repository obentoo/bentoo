# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# Remember to check the release notes for a 'Important Changes for Packagers'
# section, e.g. https://inkscape.org/doc/release_notes/1.4/Inkscape_1.4.html#Important_Changes_for_Packagers.

# Testing line, ahead of ::gentoo (1.4.4): 1.5 moves the UI to GTK 4, so the
# C++ stack becomes gtkmm:4.0 / glibmm:2.68 / cairomm:1.16 / pangomm:2.48 /
# libsigc++:3, spell checking moves from gspell to libspelling and syntax
# highlighting to gtksourceview:5. Masked in profiles/package.mask.
# BENTOO-DIVERGENCE: KEYWORDS - ~amd64 only, overlay baseline for a new line.
# BENTOO-DIVERGENCE: IUSE - exif and openmp dropped (1.5 no longer uses them).
# BENTOO-DIVERGENCE: DEPEND - GTK 4 stack; floors chosen so CMake never falls back to downloading cairo/glibmm/gtkmm.
# BENTOO-DIVERGENCE: RDEPEND - GTK 4 stack plus the 1.5 extension requirements (packaging, pyparsing).
PYTHON_COMPAT=( python3_{11..15} )
PYTHON_REQ_USE="xml(+)"

inherit cmake flag-o-matic xdg python-single-r1

MY_P="${P/_/}"
DESCRIPTION="SVG based generic vector-drawing program"
HOMEPAGE="https://inkscape.org/ https://gitlab.com/inkscape/inkscape/"
SRC_URI="https://media.inkscape.org/dl/resources/file/${MY_P}.tar.xz"
# The tarball unpacks to inkscape-<series>-dev_<date>_<commit>; src_unpack
# renames it to ${S}.
S="${WORKDIR}/${MY_P}"

LICENSE="GPL-2 LGPL-2.1"
SLOT="0"
KEYWORDS="~amd64"
IUSE="cdr dia graphicsmagick imagemagick postscript readline sourceview spell svg2 test visio wayland wpg X"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"
# Lots of test failures which need investigating, bug #871621
RESTRICT="!test? ( test ) test"

BDEPEND="
	dev-util/glib-utils
	>=sys-devel/gettext-0.17
	virtual/pkgconfig
	test? ( virtual/imagemagick-tools )
"
# cairo >= 1.18.6, glibmm >= 2.78.1 and gtkmm >= 4.13.3 are hard floors: below
# them CMakeScripts/DefineDependsandFlags.cmake fetches and builds its own copy.
# media-libs/tiff and libjpeg-turbo are required by the bundled CapyPDF (the
# new PDF export engine; no system capypdf exists in ::gentoo).
COMMON_DEPEND="${PYTHON_DEPS}
	>=app-text/poppler-0.57.0:=[cairo,lcms]
	>=dev-cpp/cairomm-1.16:1.16
	>=dev-cpp/glibmm-2.78.1:2.68
	>=dev-cpp/gtkmm-4.13.3:4.0
	>=dev-cpp/pangomm-2.48:2.48
	>=dev-libs/boehm-gc-7.1:=
	dev-libs/boost:=[stacktrace(-)]
	dev-libs/double-conversion:=
	>=dev-libs/glib-2.41:2
	dev-libs/icu:=
	>=dev-libs/libsigc++-3.6:3
	>=dev-libs/libxml2-2.7.4:=
	>=dev-libs/libxslt-1.1.25
	>=gui-libs/gtk-4.14:4[X?,wayland?]
	media-gfx/potrace
	media-libs/fontconfig
	media-libs/freetype:2
	media-libs/graphene
	>=media-libs/harfbuzz-8.0.0:=[cairo]
	media-libs/lcms:2
	media-libs/libepoxy
	media-libs/libjpeg-turbo:=
	media-libs/libpng:0=
	media-libs/tiff:=
	sci-libs/gsl:=
	virtual/zlib:=
	>=x11-libs/cairo-1.18.6
	x11-libs/gdk-pixbuf:2
	>=x11-libs/pango-1.44
	$(python_gen_cond_dep '
		dev-python/appdirs[${PYTHON_USEDEP}]
		dev-python/cachecontrol[${PYTHON_USEDEP}]
		dev-python/cssselect[${PYTHON_USEDEP}]
		dev-python/filelock[${PYTHON_USEDEP}]
		dev-python/lockfile[${PYTHON_USEDEP}]
		dev-python/lxml[${PYTHON_USEDEP}]
		dev-python/packaging[${PYTHON_USEDEP}]
		dev-python/pillow[jpeg,tiff,webp,${PYTHON_USEDEP}]
		dev-python/pyparsing[${PYTHON_USEDEP}]
		dev-python/tinycss2[${PYTHON_USEDEP}]
		media-gfx/scour[${PYTHON_USEDEP}]
	')
	cdr? (
		app-text/libwpg:0.3
		dev-libs/librevenge
		media-libs/libcdr
	)
	imagemagick? (
		!graphicsmagick? ( media-gfx/imagemagick:=[cxx] )
		graphicsmagick? ( media-gfx/graphicsmagick:=[cxx] )
	)
	readline? ( sys-libs/readline:= )
	sourceview? ( gui-libs/gtksourceview:5 )
	spell? ( app-text/libspelling:1 )
	visio? (
		app-text/libwpg:0.3
		dev-libs/librevenge
		media-libs/libvisio
	)
	wpg? (
		app-text/libwpg:0.3
		dev-libs/librevenge
	)
"
# These only use executables provided by these packages
# See share/extensions for more details. inkscape can tell you to
# install these so we could of course just not depend on those and rely
# on that.
RDEPEND="${COMMON_DEPEND}
	$(python_gen_cond_dep '
		dev-python/numpy[${PYTHON_USEDEP}]
	')
	dia? ( app-office/dia )
	postscript? ( app-text/ghostscript-gpl )
"
DEPEND="${COMMON_DEPEND}
	test? ( dev-cpp/gtest )
"

PATCHES=(
	"${FILESDIR}"/${PN}-1.4.4-respect-EPYTHON.patch # bug 924747
)

src_unpack() {
	default
	[[ -d "${S}" ]] || mv -v "${WORKDIR}/${PN}-"*-dev_202?-??-??_* "${S}" || die
}

src_prepare() {
	rm -vr src/3rdparty/2geom/tests/dependent-project || die # unused, causing bug #964016
	cmake_src_prepare
	# bug #924747
	sed -i -e "s:@GENTOO_PYTHON_INTERP@:${EPYTHON}:" src/extension/implementation/script.cpp || die
}

src_configure() {
	# ODR violation (https://gitlab.com/inkscape/lib2geom/-/issues/71, bug #859628)
	filter-lto
	# Aliasing unsafe (bug #310393)
	append-flags -fno-strict-aliasing

	local mycmakeargs=(
		# -DWITH_LPETOOL   # Compile with LPE Tool and experimental LPEs enabled
		-DWITH_NLS=ON
		-DWITH_POPPLER=ON
		-DENABLE_POPPLER_CAIRO=ON
		-DWITH_CAPYPDF=ON
		-DWITH_PROFILING=OFF
		-DWITH_INTERNAL_2GEOM=ON
		-DBUILD_TESTING=$(usex test)
		-DWITH_LIBCDR=$(usex cdr)
		-DWITH_IMAGE_MAGICK=$(usex imagemagick $(usex !graphicsmagick)) # requires ImageMagick 6, only IM must be enabled
		-DWITH_GRAPHICS_MAGICK=$(usex graphicsmagick $(usex imagemagick)) # both must be enabled to use GraphicsMagick
		-DWITH_GNU_READLINE=$(usex readline)
		-DWITH_LIBSPELLING=$(usex spell)
		-DWITH_JEMALLOC=OFF
		-DENABLE_LCMS=ON
		-DBUILD_SHARED_LIBS=ON
		-DWITH_GSOURCEVIEW=$(usex sourceview)
		-DWITH_SVG2=$(usex svg2)
		-DWITH_LIBVISIO=$(usex visio)
		-DWITH_LIBWPG=$(usex wpg)
		-DWITH_MANPAGE_COMPRESSION=OFF
	)

	cmake_src_configure
}

src_test() {
	CMAKE_SKIP_TESTS=(
		# render_text*: needs patched Cairo / maybe upstream changes
		# not yet in a release.
		# test_lpe/test_lpe64: precision differences b/c of new GCC?
		# cli_export-png-color-mode-gray-8_png_check_output: ditto?
		render_test-use
		render_test-glyph-y-pos
		render_text-glyphs-combining
		render_text-glyphs-vertical
		render_test-rtl-vertical
		test_lpe
		test_lpe64
		cli_export-png-color-mode-gray-8_png_check_output
	)

	# bug #871621
	cmake_src_compile tests
	cmake_src_test -j1
}

src_install() {
	cmake_src_install

	find "${ED}" -type f -name "*.la" -delete || die

	local extdir="${ED}"/usr/share/${PN}/extensions
	if [[ -e "${extdir}" ]] && [[ -n $(find "${extdir}" -mindepth 1) ]]; then
		python_fix_shebang "${ED}"/usr/share/${PN}/extensions
		python_optimize "${ED}"/usr/share/${PN}/extensions
	fi
}
