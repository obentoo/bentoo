# Copyright 2020-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop pax-utils xdg

# Product generation: it names the archive, the payload inside it and the mime
# file. The registry re-reads it from the download page on every bump, because
# a new generation keeps counting the same revision numbers.
MY_GEN="2026"

DESCRIPTION="A complete, free Microsoft Office-compatible alternative office suite"
HOMEPAGE="https://www.freeoffice.com"
SRC_URI="
	amd64? ( https://www.softmaker.net/down/softmaker-${PN}-${MY_GEN}-${PV}-amd64.tgz )
"
S="${WORKDIR}/${P}"

# The archive carries no licence text of its own, and the vendor publishes none
# at a stable address. SoftMaker-Office is the paid suite's agreement.
LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="~amd64"
IUSE="pax-kernel"

# <l10n flag>:<suffix of the interface files, *_<suffix>.dwr>. US English is
# the fallback interface and is always installed.
MY_LANGS=(
	ar:ar bg:bg cs:cz da:dk de:de el:gr en-GB:uk es:es et:ee fi:fi fr:fr
	hu:hu id:id it:it ja:jp kk:kz ko:kr lt:lt lv:lv nl:nl pl:pl pt:pt
	pt-BR:pb ro:ro ru:ru sk:sk sl:si sv:se tr:tr uk:ua zh:zh
)
for my_lang in "${MY_LANGS[@]}"; do
	IUSE+=" l10n_${my_lang%:*}"
done
unset my_lang

RESTRICT="bindist mirror strip"

RDEPEND="
	dev-libs/glib:2
	media-libs/fontconfig
	media-libs/gst-plugins-base:1.0
	media-libs/gstreamer:1.0
	media-libs/libglvnd[X]
	net-misc/curl
	virtual/zlib:=
	x11-libs/libX11
	x11-libs/libXext
	x11-libs/libXmu
	x11-libs/libXrandr
	x11-libs/libXrender
"

QA_PREBUILT="usr/lib*/${PN}/*"

src_unpack() {
	default
	mkdir "${S}" || die
	# Named .lzma, but compressed with xz.
	tar -C "${S}" -xJf "${PN}${MY_GEN}.tar.lzma" || die
}

src_prepare() {
	default

	local lang
	for lang in "${MY_LANGS[@]}"; do
		use "l10n_${lang%:*}" || rm ./*_"${lang#*:}".dwr || die
	done
}

# <binary> <prefix of its icons and .dsk file> <window class> <name>
freeoffice_install_app() {
	local app=${1} prefix=${2} class=${3} name=${4} size

	newbin - "${PN}-${app}" <<-EOF
		#!/bin/sh
		exec "${EPREFIX}/usr/$(get_libdir)/${PN}/${app}" "\$@"
	EOF

	for size in 16 24 32 48 64 72 128 256 512; do
		newicon -s "${size}" "icons/${prefix}_${size}.png" "${PN}-${app}.png"
	done

	# The .dsk files are upstream's menu entries without the keys its installer
	# appends; these are the same keys, pointed at our launcher and icon.
	{
		grep . "mime/${prefix}${MY_GEN:2}.dsk" || die
		cat <<-EOF || die
			Name=FreeOffice ${name}
			Icon=${PN}-${app}
			TryExec=${PN}-${app}
			Exec=${PN}-${app} %F
			StartupWMClass=${class}
		EOF
	} > "${T}/${PN}-${app}.desktop" || die
	domenu "${T}/${PN}-${app}.desktop"
}

src_install() {
	local dest="/usr/$(get_libdir)/${PN}"

	freeoffice_install_app planmaker pml pm PlanMaker
	freeoffice_install_app presentations prl pr Presentations
	freeoffice_install_app textmaker tml tm TextMaker

	insinto /usr/share/mime/packages
	doins "mime/softmaker-${PN}${MY_GEN:2}.xml"

	# mime/ holds upstream's own installer helpers.
	rm -r mime || die
	dodir "${dest}"
	cp -r . "${ED}${dest}/" || die
	if use pax-kernel; then
		pax-mark -m "${ED}${dest}"/{planmaker,presentations,textmaker}
	fi
}

pkg_postinst() {
	xdg_pkg_postinst
	elog "FreeOffice needs a free serial number. Request one at"
	elog "https://www.freeoffice.com/en/download"
}
