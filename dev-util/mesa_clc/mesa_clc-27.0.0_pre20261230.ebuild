# Copyright 2023-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# BENTOO-DIVERGENCE: KEYWORDS - ~amd64 only: a bump past ::gentoo is no longer a mirror, so it follows the overlay baseline (amd64, x86-64-v3).
# BENTOO-DIVERGENCE: IUSE - llvm_slot_23, kept in lockstep with media-libs/mesa.
# The slot is opt-in downstream: above _LLVM_NEWEST_STABLE the eclass will not
# make it a default.
# BENTOO-DIVERGENCE: REQUIRED_USE - llvm_slot_23 in the ^^ group. This ebuild
# declares no REQUIRED_USE of its own; llvm-r2.eclass builds it out of the
# LLVM_COMPAT below, so the extra slot the IUSE tag records shows up on this
# axis too. One LLVM_COMPAT edit, two divergent axes.
LLVM_COMPAT=( {18..23} )
PYTHON_COMPAT=( python3_{12..15} )
MESON_MIN_VER="1.7.0"

inherit llvm-r2 meson python-any-r1

MY_PN="mesa"
MY_PV="${PV/_/-}"

DESCRIPTION="mesa_clc tool used for building OpenCL C to SPIR-V"
HOMEPAGE="https://mesa3d.org/"

if [[ ${PV} == 9999 ]]; then
	S="${WORKDIR}/mesa_clc-${MY_PV}"
	EGIT_REPO_URI="https://gitlab.freedesktop.org/mesa/mesa.git"
	inherit git-r3
else
	GIT_COMMIT="466b755bf3dfa5470c7de5b6abd4579567d7ff31"
	S="${WORKDIR}/mesa-${GIT_COMMIT}"
	SRC_URI="https://gitlab.freedesktop.org/${MY_PN}/${MY_PN}/-/archive/${GIT_COMMIT}/mesa-${GIT_COMMIT}.tar.gz -> mesa-${MY_PV}-${GIT_COMMIT:0:10}.tar.gz"
	# gitlab.freedesktop.org keeps one archive per commit and returns it whatever
	# name is asked for, so this file comes back wrong at times (2026-12-27). The
	# second address holds the one the Manifest describes; `mirror_distfile` in
	# .autoupdate/packages.toml uploads it on every bump. A bump by hand must
	# upload it BEFORE anything asks for it: that host remembers a 404 for a year.
	# The commit is in the name because two snapshots of one day share a version.
	SRC_URI+=" https://distfiles.obentoo.org/mesa-${MY_PV}-${GIT_COMMIT:0:10}.tar.gz"
	KEYWORDS="~amd64"
fi

LICENSE="MIT"
SLOT="0"

VIDEO_CARDS="asahi panfrost"
for card in ${VIDEO_CARDS}; do
	IUSE_VIDEO_CARDS+=" video_cards_${card}"
done
IUSE="${IUSE_VIDEO_CARDS} debug"

RDEPEND="
	dev-util/spirv-tools
	$(llvm_gen_dep '
		dev-util/spirv-llvm-translator:${LLVM_SLOT}
		llvm-core/clang:${LLVM_SLOT}=
		llvm-core/llvm:${LLVM_SLOT}=
		=llvm-runtimes/libclc-${LLVM_SLOT}*
	')
"
DEPEND="${RDEPEND}
	dev-libs/expat
	>=virtual/zlib-1.2.8:=
	x11-libs/libdrm
"
# Without a lexer and a parser generator meson disables, without an error, every
# target that would use them, and the build ends with no mesa_clc to install.
BDEPEND="
	app-alternatives/lex
	app-alternatives/yacc
	${PYTHON_DEPS}
	$(python_gen_any_dep "
		>=dev-python/mako-0.8.0[\${PYTHON_USEDEP}]
		dev-python/packaging[\${PYTHON_USEDEP}]
		dev-python/pyyaml[\${PYTHON_USEDEP}]
	")
	virtual/pkgconfig
"

python_check_deps() {
	python_has_version -b ">=dev-python/mako-0.8.0[${PYTHON_USEDEP}]" &&
	python_has_version -b "dev-python/packaging[${PYTHON_USEDEP}]" &&
	python_has_version -b "dev-python/pyyaml[${PYTHON_USEDEP}]" || return 1
}

pkg_setup() {
	llvm-r2_pkg_setup
	python-any-r1_pkg_setup
}

src_configure() {
	tools_enable video_cards_asahi asahi
	tools_enable video_cards_panfrost panfrost

	tools_list() {
		local tools="$(sort -u <<< "${1// /$'\n'}")"
		echo "${tools//$'\n'/,}"
	}

	PKG_CONFIG_PATH="$(get_llvm_prefix)/$(get_libdir)/pkgconfig"

	use debug && EMESON_BUILDTYPE=debug

	local emesonargs=(
		-Dallow-broken-lto=true
		-Dllvm=enabled
		-Dshared-llvm=enabled
		-Dmesa-clc=enabled
		-Dinstall-mesa-clc=true
		-Dprecomp-compiler=enabled
		-Dinstall-precomp-compiler=true
		-Dtools=$(tools_list "${TOOLS[*]}")

		-Dgallium-drivers=''
		-Dvulkan-drivers=''

		# Set platforms empty to avoid the default "auto" setting. If
		# platforms is empty meson.build will add surfaceless.
		-Dplatforms=''

		-Dglx=disabled
		-Dlibunwind=disabled
		-Dzstd=disabled

		-Db_ndebug=$(usex debug false true)
	)

	meson_src_configure
}

src_install() {
	dobin "${BUILD_DIR}"/src/compiler/clc/mesa_clc
	dobin "${BUILD_DIR}"/src/compiler/spirv/vtn_bindgen2
	use video_cards_asahi && dobin "${BUILD_DIR}"/src/asahi/clc/asahi_clc
	use video_cards_panfrost && dobin "${BUILD_DIR}"/src/panfrost/clc/panfrost_compile
}

# $1 - VIDEO_CARDS flag (check skipped for "--")
# other args - names of tools to enable
tools_enable() {
	if [[ $1 == -- ]] || use $1; then
		shift
		TOOLS+=("$@")
	fi
}
