# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="OpenPGP keys used to sign CachyOS kernel source releases"
HOMEPAGE="https://github.com/CachyOS/linux"
# The three keys linux-cachyos's PKGBUILD lists in validpgpkeys. Peter Jung's
# ed25519 key (ptr1337@cachyos.org, created 2026-12-08) signs every release
# from cachyos-7.3.9-1 / cachyos-6.18.68-1 on; it is not cross-signed by his
# RSA key, so it was taken on the PKGBUILD's word (linux-cachyos d3958a095d),
# matched by keys.openpgp.org (verified uid) and github.com/ptr1337.gpg.
SRC_URI="
	https://keys.openpgp.org/vks/v1/by-fingerprint/E8B9AA39F054E30E8290D492C3C4820857F654FE
		-> ${P}-ptr1337.asc
	https://keys.openpgp.org/vks/v1/by-fingerprint/E18447AC260021D31F3FF6C4C8A2A4774B8B63C4
		-> ${P}-dnaim.asc
	https://keys.openpgp.org/vks/v1/by-fingerprint/FA8F4EED8E0A3C02E087A18E886DC30D41BCA90F
		-> ${P}-ptr1337-ed25519.asc
"
S=${WORKDIR}

LICENSE="public-domain"
SLOT="0"
KEYWORDS="~amd64"

src_install() {
	local files=( ${A} )
	insinto /usr/share/openpgp-keys
	newins - cachyos.asc < <(cat "${files[@]/#/${DISTDIR}/}")
}
