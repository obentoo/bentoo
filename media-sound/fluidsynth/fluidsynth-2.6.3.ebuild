# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# doc/android/fluidsynth-assetloader/CMakeLists.txt unused
CMAKE_QA_COMPAT_SKIP=yes
inherit cmake-multilib systemd toolchain-funcs

# BENTOO-DIVERGENCE: DEPEND - dev-cpp/gcem from the system instead of the
# bundled gcem submodule tarball.
# BENTOO-DIVERGENCE: IUSE - signalsmith, for the reverb engine and limiter
# that 2.6 added; ::gentoo is still on 2.5.
# BENTOO-DIVERGENCE: LICENSE - Apache-2.0 leaves with gcem (now its own
# package); MIT and 0BSD arrive with the vendored Signalsmith libraries.
# BENTOO-DIVERGENCE: KEYWORDS - ~amd64 only: this is a version ahead of
# ::gentoo, not a mirror, so the overlay's amd64 baseline applies.

# Signalsmith (reverb engine + limiter) is a tree of header-only libraries with
# no upstream install rules. fluidsynth pins "basics" as a git submodule (an
# untagged commit), and basics pulls the other three with CMake FetchContent,
# which the sandbox blocks. They are vendored here and handed to FetchContent
# offline; gcem, the other submodule, comes from dev-cpp/gcem instead.
SIGNALSMITH_BASICS_COMMIT="012d2be17b0eb6839628f8c73687c4ccccc1bb01"
SIGNALSMITH_LINEAR_PV="0.3.1"
SIGNALSMITH_DSP_PV="1.7.1"
SIGNALSMITH_HILBERT_PV="1.0.0"

DESCRIPTION="Software real-time synthesizer based on the Soundfont 2 specifications"
HOMEPAGE="https://www.fluidsynth.org"
SRC_URI="
	https://github.com/FluidSynth/${PN}/archive/v${PV}.tar.gz -> ${P}.tar.gz
	signalsmith? (
		https://github.com/Signalsmith-Audio/basics/archive/${SIGNALSMITH_BASICS_COMMIT}.tar.gz
			-> signalsmith-basics-${SIGNALSMITH_BASICS_COMMIT}.tar.gz
		https://github.com/Signalsmith-Audio/linear/archive/${SIGNALSMITH_LINEAR_PV}.tar.gz
			-> signalsmith-linear-${SIGNALSMITH_LINEAR_PV}.tar.gz
		https://github.com/Signalsmith-Audio/dsp/archive/v${SIGNALSMITH_DSP_PV}.tar.gz
			-> signalsmith-dsp-${SIGNALSMITH_DSP_PV}.tar.gz
		https://github.com/Signalsmith-Audio/hilbert-iir/archive/${SIGNALSMITH_HILBERT_PV}.tar.gz
			-> signalsmith-hilbert-iir-${SIGNALSMITH_HILBERT_PV}.tar.gz
	)
"

# MIT for signalsmith basics/linear/dsp, 0BSD for signalsmith hilbert-iir
LICENSE="LGPL-2.1+ signalsmith? ( MIT 0BSD )"
SLOT="0/3"
KEYWORDS="~amd64"
IUSE="alsa dbus debug doc ipv6 jack ladspa openmp oss pipewire portaudio pulseaudio +readline sdl +signalsmith +sndfile systemd threads"

BDEPEND="
	virtual/pkgconfig
	doc? (
		app-text/doxygen
		dev-libs/libxslt
	)
"
COMMON_DEPEND="
	alsa? ( media-libs/alsa-lib[${MULTILIB_USEDEP}] )
	dbus? ( sys-apps/dbus[${MULTILIB_USEDEP}] )
	jack? ( virtual/jack[${MULTILIB_USEDEP}] )
	ladspa? (
		media-libs/ladspa-sdk[${MULTILIB_USEDEP}]
		media-plugins/cmt-plugins[${MULTILIB_USEDEP}]
	)
	pipewire? ( media-video/pipewire:0=[${MULTILIB_USEDEP}] )
	portaudio? ( media-libs/portaudio[${MULTILIB_USEDEP}] )
	pulseaudio? ( media-libs/libpulse[${MULTILIB_USEDEP}] )
	readline? ( sys-libs/readline:0=[${MULTILIB_USEDEP}] )
	sdl? ( media-libs/libsdl3[${MULTILIB_USEDEP}] )
	sndfile? ( media-libs/libsndfile[${MULTILIB_USEDEP}] )
	systemd? ( sys-apps/systemd )
"
# gcem is header-only: needed at build time on the target (DEPEND, not
# BDEPEND), never at runtime.
DEPEND="
	${COMMON_DEPEND}
	dev-cpp/gcem
"
RDEPEND="
	${COMMON_DEPEND}
	media-sound/fluid-soundfont
"

DOCS=( AUTHORS CONTRIBUTING.md README.md THANKS TODO doc/fluidsynth-v20-devdoc.txt )

pkg_pretend() {
	[[ ${MERGE_TYPE} != binary ]] && use openmp && tc-check-openmp
}

pkg_setup() {
	[[ ${MERGE_TYPE} != binary ]] && use openmp && tc-check-openmp
}

src_unpack() {
	default

	if use signalsmith; then
		# add_subdirectory() needs it inside the source tree
		rmdir "${S}"/signalsmith-audio-basics || die
		ln -sfT ../basics-${SIGNALSMITH_BASICS_COMMIT} \
			"${S}"/signalsmith-audio-basics || die
	fi
}

src_configure() {
	local mycmakeargs=(
		# Header-only, from dev-cpp/gcem. Skips the bundled submodule and the
		# download fallback in cmake_admin/FindGCEM.cmake.
		-DGCEM_INCLUDE_DIR="${ESYSROOT}/usr/include"
		-Denable-alsa=$(usex alsa)
		-Denable-aufile=ON
		-Denable-dbus=$(usex dbus)
		-Denable-dsound=OFF # Windows
		-Denable-floats=OFF # float instead of double for DSP samples
		-Denable-fpe-check=$(usex debug)
		-Denable-ipv6=$(usex ipv6)
		-Denable-jack=$(usex jack)
		-Denable-ladspa=$(usex ladspa)
		-Denable-midishare=OFF # http://midishare.sourceforge.net/
		-Denable-network=ON
		-Denable-openmp=$(usex openmp)
		-Denable-opensles=OFF
		-Denable-oboe=OFF # requires OpenSLES and/or AAudio
		-Denable-oss=$(usex oss)
		-Denable-libsndfile=$(usex sndfile)
		-Denable-native-dls=ON
		-Denable-portaudio=$(usex portaudio)
		-Denable-profiling=$(usex debug)
		-Denable-pulseaudio=$(usex pulseaudio)
		-Denable-pipewire=$(usex pipewire)
		-Denable-readline=$(usex readline)
		-Denable-sdl3=$(usex sdl)
		-Denable-signalsmith=$(usex signalsmith)
		-Denable-systemd=$(multilib_native_usex systemd)
		-Denable-threads=$(usex threads)
		-Denable-trap-on-fpe=$(usex debug)
		-Denable-ubsan=OFF # compile and link against UBSan (for debugging fluidsynth internals)
		-Denable-waveout=OFF # Windows
		-Denable-winmidi=OFF # Windows
		-Dosal=cpp11 # instead of glib
		$(cmake_use_find_package doc Doxygen)
		-DFLUID_DAEMON_ENV_FILE="/etc/fluidsynth.conf"
		-DDEFAULT_SOUNDFONT="/usr/share/sounds/sf2/FluidR3_GM.sf2"
	)

	if use signalsmith; then
		# basics' CMakeLists.txt FetchContent_Declare()s these three; point
		# each at its vendored tarball so nothing is fetched at build time.
		mycmakeargs+=(
			-DFETCHCONTENT_FULLY_DISCONNECTED=ON
			-DFETCHCONTENT_SOURCE_DIR_SIGNALSMITH-LINEAR="${WORKDIR}/linear-${SIGNALSMITH_LINEAR_PV}"
			-DFETCHCONTENT_SOURCE_DIR_SIGNALSMITH-DSP="${WORKDIR}/dsp-${SIGNALSMITH_DSP_PV}"
			-DFETCHCONTENT_SOURCE_DIR_SIGNALSMITH-HILBERT="${WORKDIR}/hilbert-iir-${SIGNALSMITH_HILBERT_PV}"
		)
	fi

	cmake-multilib_src_configure
}

multilib_src_compile() {
	cmake_src_compile
	use doc && multilib_is_native_abi && cmake_build doxygen
}

multilib_src_test() {
	eninja check
}

multilib_src_install() {
	if multilib_is_native_abi ; then
		systemd_dounit "${BUILD_DIR}/fluidsynth.service"

		insinto /etc
		doins "${BUILD_DIR}/fluidsynth.conf"

		use doc && HTML_DOCS=( "${BUILD_DIR}"/doc/api/html/. )
	fi

	cmake_src_install
}

multilib_src_install_all() {
	docinto pdf
	dodoc doc/*.pdf

	docinto examples
	dodoc doc/examples/*.{c,cxx}

	newinitd "${FILESDIR}/fluidsynth.init" fluidsynth
	newconfd "${FILESDIR}/fluidsynth.confd" fluidsynth
}

pkg_postinst() {
	elog "When using fluidsynth as a system service, make sure"
	elog "to configure your fluidsynth settings globally in "
	elog "/etc/fluidsynth.conf or per-user in ~/.config/fluidsynth"
}
