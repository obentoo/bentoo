# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=( python3_{12..15} )

inherit cmake edo flag-o-matic python-r1

# The "eigen;" line of cmake/deps.txt at tag v${PV} (here the Eigen 5.0.1 tag).
EIGEN_COMMIT="bc3b39870ecb690a623a3f49149a358b95c5781d"

DESCRIPTION="Cross-platform, high performance ML inferencing and training accelerator"
HOMEPAGE="
	https://onnxruntime.ai
	https://github.com/microsoft/onnxruntime
"
SRC_URI="
	https://github.com/microsoft/onnxruntime/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/eigen-mirror/eigen/archive/${EIGEN_COMMIT}.tar.gz ->
		eigen-mirror-${EIGEN_COMMIT}.tar.gz
"

LICENSE="MIT"
SLOT="0"
# ~amd64 only, and that is a packaging decision rather than an upstream
# limitation: upstream builds and publishes aarch64 artifacts. Story 002
# keyworded ~arm64 against a qemu-user chroot build that was descoped on
# 2026-08-08, which left the keyword asserting a build nobody had run.
# Shipping an unvalidated keyword is worse than shipping none: it tells an
# arm64 user the package was considered when it was only assumed. Restore
# ~arm64 together with a recorded arm64 build, not before.
KEYWORDS="~amd64"
IUSE="python test"
REQUIRED_USE="${PYTHON_REQUIRED_USE}"
RESTRICT="!test? ( test )"

# The -bin package installs the same 26 paths this one does -- libonnxruntime.so
# and its SONAMEs, libonnxruntime_providers_shared.so, the whole
# /usr/include/onnxruntime tree, lib/cmake/onnxruntime/ and the .pc file. Same
# upstream, same version, same install prefix: they are two ways to get one
# library, not two libraries. Observed on 2026-08-08 as a real merge failure
# with -bin already installed, which is the only way this surfaces -- an
# unprivileged image build never runs collision-protect.
#
# Hard blocker rather than soft, matching sci-ml/lemonade{,-bin} in this
# overlay: portage cannot resolve the conflict by ordering, because neither
# package is an upgrade path for the other. One has to be unmerged by hand.
# sci-ml/onnx is pinned to the 1.23 series: onnxruntime 1.32 is built against
# onnx 1.23.2 (cmake/deps.txt) and registers the opset 28 schemas, which older
# onnx does not declare (`DepthToSpace_Onnx_ver28 is not a member of onnx`).
# The floor is -r1 because 1.23.2-r0 shipped a hidden-visibility libonnx that
# this package cannot link against (undefined onnx:: references).
# The upper bound stays because libonnx carries no versioned soname, so nothing
# would force a rebuild after an onnx 1.24 upgrade. Re-read deps.txt on every
# bump: the autoupdate copies this pin verbatim.
RDEPEND="
	!!sci-libs/onnxruntime-bin

	dev-cpp/abseil-cpp:=
	dev-libs/cpuinfo
	dev-libs/protobuf:=
	dev-libs/re2:=
	>=sci-ml/onnx-1.23.2-r1[disableStaticReg]
	<sci-ml/onnx-1.24

	python? (
		${PYTHON_DEPS}
		dev-python/coloredlogs[${PYTHON_USEDEP}]
		dev-python/flatbuffers[${PYTHON_USEDEP}]
		>=dev-python/numpy-2[${PYTHON_USEDEP}]
		dev-python/packaging[${PYTHON_USEDEP}]
		dev-python/protobuf[${PYTHON_USEDEP}]
		dev-python/sympy[${PYTHON_USEDEP}]
		>=sci-ml/onnx-1.23.2-r1[${PYTHON_USEDEP}]
	)
"
DEPEND="
	${RDEPEND}
	dev-cpp/ms-gsl
	dev-cpp/nlohmann_json
	dev-cpp/safeint
	dev-libs/boost
	dev-libs/date
	dev-libs/flatbuffers

	python? (
		dev-python/pybind11[${PYTHON_USEDEP}]
		sci-libs/dlpack
	)
"
BDEPEND="
	${PYTHON_DEPS}

	test? (
		dev-cpp/gtest
		$(python_gen_any_dep '>=sci-ml/onnx-1.23.2-r1[${PYTHON_USEDEP}]')

		python? ( dev-python/pytest[${PYTHON_USEDEP}] )
	)
"

# use-system-libraries is version-specific by construction, not by accident:
# most of its hunks take the upstream `PATCH_COMMAND ${Patch_EXECUTABLE} ...`
# lines as context, and upstream edits those every release. 1.30.0 dropped the
# `FIND_PACKAGE_ARGS NAMES cpuinfo` and `NAMES xnnpack` declarations and split
# the cpuinfo block into three branches (ARM64 / Linux / fallback), so three
# hunks were rejected -- and eapply aborts the whole src_prepare on a single
# rejection, which left 1.30.0 unbuildable for everyone. Reported and rebased
# by IlgazC in obentoo/bentoo#46. 1.31.0 broke it again with a single context
# line: google_benchmark gained a version floor (`FIND_PACKAGE_ARGS 1.9.5 NAMES
# benchmark`). Dry-run every patch on a clean tree at each
# bump; the rename has to travel with it.
PATCHES=(
	"${FILESDIR}/${PN}-1.22.2-relax-the-dependency-on-flatbuffers.patch"
	"${FILESDIR}/${PN}-1.24.4-no-werror.patch"
	"${FILESDIR}/${PN}-1.31.0-use-system-libraries.patch"
)

CMAKE_USE_DIR="${S}/cmake"

# The `$(python_get_sitedir)/onnx/onnx-ml.proto` file is used during tests
python_check_deps() {
	! use test && return 0
	python_has_version ">=sci-ml/onnx-1.23.2-r1[${PYTHON_USEDEP}]"
}

src_prepare() {
	cmake_src_prepare

	# What cmake/external/eigen.cmake would apply through PATCH_COMMAND.
	cd "${WORKDIR}/eigen-${EIGEN_COMMIT}" || die
	eapply "${S}"/cmake/patches/eigen/s390x-build-werror.patch
	eapply "${S}"/cmake/patches/eigen/sse2-pcmp-lt-int64-sign.patch
}

src_configure() {
	# Python is used at build time unconditionally
	python_setup

	local mycmakeargs=(
		-Donnxruntime_BUILD_SHARED_LIB=on

		-Donnxruntime_BUILD_UNIT_TESTS=$(usex test)
		-Donnxruntime_ENABLE_PYTHON=$(usex python)

		# Use the Eigen that upstream pins in cmake/deps.txt, from the same
		# github eigen-mirror: 5.0.1 plus the patches src_prepare applies.
		# ::gentoo's dev-cpp/eigen-5.0.1 does not carry those patches.
		# Pointing FETCHCONTENT_SOURCE_DIR_EIGEN3 at the pre-fetched, hash-
		# pinned distfile also keeps CMake FetchContent off the network. It
		# bypasses upstream's pin and PATCH_COMMAND, so a stale EIGEN_COMMIT
		# does not fail: re-read cmake/deps.txt and cmake/external/eigen.cmake
		# on every bump.
		-DFETCHCONTENT_SOURCE_DIR_EIGEN3="${WORKDIR}/eigen-${EIGEN_COMMIT}"

		# This makes it possible for `find_path` to find the `onnx-ml.proto` file
		-DCMAKE_INCLUDE_PATH="$(python_get_sitedir)"

		-Wno-dev
	)

	append-ldflags -Wl,-z,noexecstack

	if use python; then
		python_foreach_impl cmake_src_configure
	else
		cmake_src_configure
	fi
}

src_compile() {
	if use python; then
		python_foreach_impl cmake_src_compile
	else
		cmake_src_compile
	fi
}

# Adapted from `run_onnxruntime_tests` in `tools/ci_build/build.py`
python_test() {
	cd "${BUILD_DIR}" || die
	epytest --pyargs \
		onnxruntime_test_python.py \
		onnxruntime_test_python_backend.py \
		onnxruntime_test_python_mlops.py \
		onnxruntime_test_python_sparse_matmul.py
}

src_test() {
	# https://bugs.gentoo.org/975584
	local GTEST_SKIP_TESTS=(
		"ActivationOpNoInfTest.Softsign"
		"NhwcTransformerTests.ConvFloat_UsesNhwcOnlyWithKleidi"
		"Random.MultinomialDefaultDType"
		"Random.MultinomialGoodCase"
		"SamplingTest.Gpt2Sampling_CPU"
		"SignalOpsTest.DFT17_2D_complex_onesided_inverse"
		"SignalOpsTest.DFT17_IRFFT_naive"
		"SignalOpsTest.DFT17_IRFFT_radix2"
		"SignalOpsTest.DFT17_RFFT_IRFFT_roundtrip"
		"SignalOpsTest.DFT20_2D_complex_onesided_inverse"
		"SignalOpsTest.DFT20_IRFFT_naive"
		"SignalOpsTest.DFT20_IRFFT_radix2"
		"SignalOpsTest.DFT20_RFFT_IRFFT_roundtrip"
	)
	local -x GTEST_FILTER="*:-$(IFS=':'; echo "${GTEST_SKIP_TESTS[*]}")"

	if use python; then
		python_foreach_impl cmake_src_test
		python_foreach_impl python_test
	else
		cmake_src_test
	fi
}

# There is some custom logic in `setup.py`
python_install() {
	cd "${BUILD_DIR}" || die
	edo "${EPYTHON}" ../setup.py install \
		--prefix="${EPREFIX}/usr" \
		--root="${D}"

	rm -rf "${D}/$(python_get_sitedir)"/*.egg-info || die
	python_optimize
}

src_install() {
	if use python; then
		python_foreach_impl cmake_src_install
		python_foreach_impl python_install
	else
		cmake_src_install
	fi

	einstalldocs
}
