# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake edo flag-o-matic multiprocessing

MY_P="SVT-AV2-${PV}"

DESCRIPTION="Scalable Video Technology for AV2 (SVT-AV2 encoder)"
HOMEPAGE="https://github.com/AOMediaCodec/SVT-AV2"
SRC_URI="https://github.com/AOMediaCodec/SVT-AV2/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/${MY_P}"

# Clear-BSD: the project; BSD-2: code inherited from SVT-AV1; BSD: fastfeat;
# ISC: x86inc.asm; MIT: vector.[ch], safestringlib.
# Also see "Alliance for Open Media Patent License 1.0" (PATENTS)
LICENSE="Clear-BSD BSD BSD-2 ISC MIT"
# The soname stays at 0 while upstream changes the API between commits, so the
# subslot follows the version.
SLOT="0/${PV}"
KEYWORDS="~amd64"
IUSE="test"
RESTRICT="!test? ( test )"

BDEPEND="
	>=dev-lang/nasm-2.14
	test? ( dev-util/gtest-parallel )
"

DOCS=(
	CHANGELOG.md PATENTS README.md
	Docs/{AV2-Feature-Support,CommonQuestions,Parameters,svt-av2_encoder_user_guide}.md
)

src_prepare() {
	# Keep the toolchain's _FORTIFY_SOURCE level, https://bugs.gentoo.org/890280
	sed -i -e '/add_definitions(-D_FORTIFY_SOURCE=2)/d' CMakeLists.txt || die

	# Do not install the test binaries
	sed -i -e '/^install(/,/)/d' test/CMakeLists.txt test/api_test/CMakeLists.txt || die

	cmake_src_prepare
}

src_configure() {
	# Without it the encoder is a debug build: it tracks every allocation,
	# prints the report on exit and aborts on asserts.
	append-cppflags -DNDEBUG

	local mycmakeargs=(
		-DBUILD_APPS=ON
		-DBUILD_TESTING=$(usex test)
		-DCMAKE_OUTPUT_DIRECTORY="${BUILD_DIR}"
		# AVX-512 code is selected at run time
		-DENABLE_AVX512=ON
		# Leave these to the user's CFLAGS
		-DENABLE_STACK_PROTECTOR=OFF
		-DNATIVE=OFF
		-DSVT_AV2_LTO=OFF
	)

	cmake_src_configure
}

src_test() {
	# SvtAv2ApiTests is left out: upstream's CI skips it because parts of it fail
	edo gtest-parallel --workers "$(get_makeopts_jobs)" \
		"${BUILD_DIR}"/SvtAv2UnitTests \
		"${BUILD_DIR}"/SvtAv2SingleThreadTests
}
