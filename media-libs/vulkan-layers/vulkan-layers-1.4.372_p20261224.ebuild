# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

MY_PN=Vulkan-ValidationLayers
PYTHON_COMPAT=( python3_{11..15} )
inherit cmake-multilib python-any-r1

if [[ ${PV} == *9999* ]]; then
	EGIT_REPO_URI="https://github.com/KhronosGroup/${MY_PN}.git"
	EGIT_SUBMODULES=()
	inherit git-r3
else
	EGIT_COMMIT="0f428195cb9611e92f0f46905d2b005fef7089f8"
	SRC_URI="https://github.com/KhronosGroup/${MY_PN}/archive/${EGIT_COMMIT}.tar.gz -> ${P}.tar.gz"
	KEYWORDS="~amd64"
	S="${WORKDIR}"/${MY_PN}-${EGIT_COMMIT}
fi

DESCRIPTION="Vulkan Validation Layers"
HOMEPAGE="https://github.com/KhronosGroup/Vulkan-ValidationLayers"

LICENSE="Apache-2.0"
SLOT="0"
IUSE="wayland test X"
RESTRICT="!test? ( test ) test"

# BENTOO-DIVERGENCE: KEYWORDS - ~amd64 only: a bump past ::gentoo is no longer a mirror, so it follows the overlay baseline (amd64, x86-64-v3).
# BENTOO-DIVERGENCE: DEPEND - ::gentoo pins the SDK in lockstep (~pkg-${PV});
# bentoo ships snapshots that bump on independent dates, so an exact pin can
# never be satisfied. Floors on the companion snapshots keep the coupling the
# pins exist to enforce. The build refuses headers older than its own base
# version, so those two floors follow PV; raise the SPIR-V ones by hand.
RDEPEND=">=dev-util/spirv-tools-1.4.357.0_p20260917[${MULTILIB_USEDEP}]"
DEPEND="${RDEPEND}
	${PYTHON_DEPS}
	>=dev-util/glslang-1.4.357.0_p20260911:=[${MULTILIB_USEDEP}]
	>=dev-util/spirv-headers-1.4.363.0_p20261125
	>=dev-util/vulkan-headers-$(ver_cut 1-3)
	>=dev-util/vulkan-utility-libraries-$(ver_cut 1-3):=[${MULTILIB_USEDEP}]
	wayland? ( dev-libs/wayland:=[${MULTILIB_USEDEP}] )
	X? (
		x11-libs/libX11:=[${MULTILIB_USEDEP}]
		x11-libs/libXrandr:=[${MULTILIB_USEDEP}]
	)
"

QA_SONAME="/usr/lib[^/]*/libVkLayer_khronos_validation.so"

# BENTOO-DIVERGENCE: PATCHES - descriptor-hashing-32bit-align, ours alone.
# tests-no-static is ::gentoo's, verbatim, and still needed: this snapshot's
# tests/framework links SPIRV-Tools-static, a target dev-util/spirv-tools
# never exports (SPIRV_TOOLS_BUILD_STATIC=OFF), so USE=test fails at
# configure without it. It applies here with --fuzz=0.
PATCHES=(
	"${FILESDIR}"/${PN}-1.4.335.0-tests-no-static.patch
	"${FILESDIR}"/${PN}-descriptor-hashing-32bit-align.patch
)

multilib_src_configure() {
	local mycmakeargs=(
		-DCMAKE_C_FLAGS="${CFLAGS} -DNDEBUG"
		-DCMAKE_CXX_FLAGS="${CXXFLAGS} -DNDEBUG"
		-DCMAKE_SKIP_RPATH=ON
		-DBUILD_WERROR=OFF
		-DBUILD_WSI_WAYLAND_SUPPORT=$(usex wayland)
		-DBUILD_WSI_XCB_SUPPORT=$(usex X)
		-DBUILD_WSI_XLIB_SUPPORT=$(usex X)
		-DBUILD_TESTS=$(usex test)
		-DVULKAN_HEADERS_INSTALL_DIR="${ESYSROOT}/usr"
		-DFETCHCONTENT_FULLY_DISCONNECTED=ON
		-DUPDATE_DEPS=OFF
	)
	cmake_src_configure
}

multilib_src_test() {
	addwrite "/dev/dri/renderD128"
	cmake_src_test
}

multilib_src_install_all() {
	find "${ED}" -type f -name \*.a -delete || die
}
