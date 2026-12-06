# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# Based on ::gentoo's fakeroot-2.1.4 (multilib, test-xattr2 patch), which
# replaced this overlay's single-ABI 2.1.4 copy. What is still ours is
# declared below; everything else follows ::gentoo verbatim.
#
# multilib because LD_PRELOAD (bug #929051)
PLOCALES="de es fr nl pt ro sv"
inherit autotools flag-o-matic multilib-minimal plocale

DESCRIPTION="A fake root environment by means of LD_PRELOAD and SysV IPC (or TCP) trickery"
# BENTOO-DIVERGENCE: metadata.xml - a <longdescription> and an upstream
# <bugs-to> pointing at the Debian BTS, where fakeroot is actually developed.
# BENTOO-DIVERGENCE: HOMEPAGE - tracker.debian.org, where ::gentoo still points
# at packages.qa.debian.org. Probed 2026-09-07: their URL answers 301 and
# redirects to exactly this one.
HOMEPAGE="https://tracker.debian.org/pkg/fakeroot"
SRC_URI="mirror://debian/pool/main/${PN:0:1}/${PN}/${P/-/_}.orig.tar.xz"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~alpha ~amd64 ~arm ~arm64 ~hppa ~ppc ~ppc64 ~riscv ~s390 ~sparc ~x86"
IUSE="acl debug nls test"
RESTRICT="!test? ( test )"

DEPEND="
	sys-libs/libcap
	acl? ( sys-apps/acl )
	test? ( app-arch/sharutils )
"
BDEPEND="nls? ( app-text/po4a )"

# BENTOO-DIVERGENCE: DOCS - INSTALL.md added: since 2.x it documents the
# autotools/meson split upstream says will end with one of the two removed.
DOCS=( AUTHORS BUGS DEBUG INSTALL.md README doc/README.saving )

# BENTOO-DIVERGENCE: PATCHES - fakeroot-2.1.4-musl.patch, ::gentoo's
# 1.32.2 musl fix rebased onto 2.1.4 (only its faked.c printf/scanf half is
# left; the libfakeroot.c half is upstream). ::gentoo dropped it in 2.1.4.
# It replaces %ll* with the PRI*/SCN* macros for uint64_t values. Where
# uint64_t is unsigned long -- x86_64 glibc and musl alike -- the old format
# is a -Wformat mismatch of equal width, not a miscompile: the patch keeps
# the build warning-clean, it does not change behaviour.
PATCHES=(
	"${FILESDIR}"/${PN}-2.1.4-test-xattr2.patch
	"${FILESDIR}"/${PN}-2.1.4-musl.patch
)

src_prepare() {
	default

	disable_locale() {
		local locale=${1}

		sed -i -e "s: ${locale}::" doc/po4a/po4a.cfg doc/Makefile.am || die
	}

	plocale_find_changes doc/po4a/po '' '.po'
	plocale_for_each_disabled_locale disable_locale

	# We could make this conditional and disable the autodependency in
	# autotools.eclass but it'd make it too easy for NLS builds to be broken
	# and us not realise.
	eautoreconf
}

multilib_src_configure() {
	export ac_cv_header_sys_acl_h=$(usex acl)
	use acl || export ac_cv_search_acl_get_fd=no # bug 759568
	use debug && append-cppflags -DLIBFAKEROOT_DEBUGGING

	# https://bugs.gentoo.org/834445
	# https://gcc.gnu.org/bugzilla/show_bug.cgi?id=101270
	filter-flags -fno-semantic-interposition

	ECONF_SOURCE="${S}" econf --disable-static
}

multilib_src_compile() {
	local enabled_locales=$(plocale_get_locales)

	if use nls && [[ -n ${enabled_locales} ]] ; then
		# Create translated man pages
		# BENTOO-DIVERGENCE: COMPILE - po4a reads its config from ${S}. ::gentoo's
		# multilib 2.1.4 builds out of source but still passes the relative
		# po4a/po4a.cfg, which does not exist in the build tree's doc/, so
		# USE=nls dies with "File po4a/po4a.cfg does not exist." The translated
		# pages are still written here, where doc/<lang>/Makefile installs them.
		pushd doc >/dev/null || die
		po4a -v -k 0 --variable "srcdir=${S}/doc/" "${S}"/doc/po4a/po4a.cfg || die
		popd >/dev/null || die
	fi

	emake
}

multilib_src_test() {
	multilib_is_native_abi && emake check
}

multilib_src_install_all() {
	default

	# no static archives
	find "${ED}" -name '*.la' -delete || die
}
