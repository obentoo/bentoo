# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# BENTOO-DIVERGENCE: KEYWORDS - ~amd64 only: a bump past ::gentoo is no longer a
#   mirror, so it follows the overlay baseline (amd64, x86-64-v3).
# BENTOO-DIVERGENCE: version - ahead-of-::gentoo copy of 1.10.6 at 1.13.13 (security fixes).
# BENTOO-DIVERGENCE: BDEPEND - built with ego instead of dev-go/gox, a
#   cross-compilation wrapper with nothing to add for one target; go floor added.
# BENTOO-DIVERGENCE: LICENSE - Unicode-DFS-2016 added: go-textseg embeds Unicode tables.

inherit go-module

DESCRIPTION="The open source infrastructure as code tool"
HOMEPAGE="https://www.opentofu.org/"
SRC_URI="https://github.com/opentofu/${PN}/archive/v${PV}.tar.gz -> ${P}.tar.gz"
# Vendored dependency tree, generated with `go mod vendor` and hosted by the
# overlay (see scripts/go-vendor.sh). It carries a checksum in the Manifest, so
# the build needs no network and stays inside the sandbox.
SRC_URI+=" https://distfiles.obentoo.org/${P}-vendor.tar.xz"

LICENSE="MPL-2.0"
# Dependent (bundled, statically linked) Go module licenses, surveyed from the
# modules `go list -deps ./cmd/tofu` names (Unicode: go-textseg tables).
LICENSE+=" Apache-2.0 BSD BSD-2 ISC MIT Unicode-DFS-2016"
SLOT="0"
KEYWORDS="~amd64"

# The go directive of go.mod.
BDEPEND=">=dev-lang/go-1.27.5"

RESTRICT="test"

DOCS=( {README,CHANGELOG}.md )

src_compile() {
	# Upstream releases are static (scripts/build.sh).
	export CGO_ENABLED=0
	# Without version.dev=no the binary reports itself as "${PV}-dev".
	ego build -trimpath \
		-ldflags "-X github.com/opentofu/opentofu/version.dev=no" \
		-o bin/tofu ./cmd/tofu
}

src_install() {
	dobin bin/tofu
	einstalldocs
}

pkg_postinst() {
	elog "If you would like to install shell completions please run:"
	elog "    tofu -install-autocomplete"
}
