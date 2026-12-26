# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# BENTOO-DIVERGENCE: KEYWORDS - ~amd64 only: a bump past ::gentoo is no longer a
#   mirror, so it follows the overlay baseline (amd64, x86-64-v3).
# BENTOO-DIVERGENCE: version - ahead-of-::gentoo copy of 1.8.2.6 at 2.0.0.
# BENTOO-DIVERGENCE: INHERIT - go-module and shell-completion: 2.0 is a rewrite
#   in Go, 1.x was a set of shell scripts.
# BENTOO-DIVERGENCE: DEFINED_PHASES - compile and test for the same reason; the
#   install script of 2.0 downloads a prebuilt binary, so it is not used.
# BENTOO-DIVERGENCE: BDEPEND - the Go floor of go.mod, and dash for the tests.
# BENTOO-DIVERGENCE: IUSE - test (and its RESTRICT): 1.x had no test suite to run.
# BENTOO-DIVERGENCE: metadata.xml - maintained by the overlay, not by ::gentoo.
# BENTOO-DIVERGENCE: PATCHES - "distrobox migrate" deleted a container that had
#   a custom home and then failed to recreate it.
# BENTOO-DIVERGENCE: LICENSE - the statically linked Go modules added.

inherit go-module shell-completion xdg-utils

DESCRIPTION="Use any Linux distribution inside your terminal (powered by docker/podman)"
HOMEPAGE="https://distrobox.it/
	https://github.com/89luca89/distrobox/"
SRC_URI="https://github.com/89luca89/${PN}/archive/${PV}.tar.gz -> ${P}.gh.tar.gz"
# Vendored dependency tree, generated with `go mod vendor` and hosted by the
# overlay (see scripts/go-vendor.sh).
SRC_URI+=" https://distfiles.obentoo.org/${P}-vendor.tar.xz"

LICENSE="GPL-3"  # GPL-3.0-only !
# Dependent (statically linked) Go module licenses, surveyed from the modules
# `go list -deps ./cmd/distrobox` names.
LICENSE+=" Apache-2.0 BSD MIT"
SLOT="0"
KEYWORDS="~amd64"
IUSE="gui test"
RESTRICT="!test? ( test )"

RDEPEND="
	|| (
		app-containers/docker
		app-containers/podman
	)
"
# The go directive of go.mod. The tests run the container scripts under dash.
BDEPEND="
	>=dev-lang/go-1.26.0
	test? ( app-shells/dash )
"

PATCHES=( "${FILESDIR}/${PN}-2.0.0-migrate-custom-home.patch" )

src_compile() {
	# Upstream releases are static (Makefile).
	export CGO_ENABLED=0
	ego build -trimpath \
		-ldflags "-X github.com/89luca89/distrobox/pkg/version.Version=${PV}" \
		-o bin/distrobox ./cmd/distrobox
}

src_test() {
	ego test ./...
}

src_install() {
	dobin bin/distrobox

	# The 1.x command names: the binary dispatches on argv[0]. Exported desktop
	# entries and existing containers still call them.
	local cmd
	for cmd in assemble create enter ephemeral generate-entry ls list rm stop upgrade; do
		dosym distrobox "/usr/bin/distrobox-${cmd}"
	done

	# Scripts bind-mounted into the containers. They must sit beside the binary:
	# when missing there, each user gets a private copy in their home instead,
	# which no later update refreshes.
	dobin internal/inside-distrobox/assets/distrobox-{init,export,host-exec}

	doman man/man1/*.1
	dobashcomp completions/bash/distrobox
	dozshcomp completions/zsh/_distrobox

	if use gui ; then
		insinto /usr/share/icons
		doins -r icons/hicolor
		insinto /usr/share/icons/hicolor/scalable/apps
		doins icons/terminal-distrobox-icon.svg
	fi

	dodoc docs/{README,compatibility}.md extras/distrobox-example-manifest.ini
}

pkg_postinst() {
	if use gui ; then
		xdg_icon_cache_update
	fi

	local ver
	for ver in ${REPLACING_VERSIONS} ; do
		if ver_test "${ver}" -lt 2 ; then
			elog "Containers created by distrobox 1.x keep working. To move one to the"
			elog "2.0 layout run: distrobox migrate <name> (or --all)."
			ewarn "distrobox.conf and ~/.distroboxrc are no longer run as shell scripts, only"
			ewarn "read as key=value lines. With anything else in them (an \"if\", a call to"
			ewarn "xhost) every distrobox command fails: move those lines elsewhere."
			break
		fi
	done
}

pkg_postrm() {
	if use gui ; then
		xdg_icon_cache_update
	fi
}
