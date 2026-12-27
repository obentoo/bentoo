# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit desktop xdg

# Product generation: it names the archive, the payload inside it, the mime
# file and the commands (textmaker26). A new one needs a new product key, so it
# is changed by hand, never by a bump of the revision.
MY_GEN="2026"

DESCRIPTION="Commercial Microsoft Office-compatible office suite"
HOMEPAGE="https://www.softmaker.com/en/products/softmaker-office"
SRC_URI="https://www.softmaker.net/down/${PN}-${MY_GEN}-${PV}-amd64.tgz"
S="${WORKDIR}/${P}"

# The licence text is license.rtf, inside inst/docs_overwrite_us.zip.
LICENSE="SoftMaker-Office"
SLOT="0"
KEYWORDS="-* ~amd64"
IUSE="cups"
RESTRICT="bindist mirror strip"

# Gentoo L10N code, or "code:suffix" when upstream's *_<suffix>.dwr differs.
# US English (*_us.dwr) is the fallback UI language and is always kept.
LANGUAGES="ar bg cs:cz da:dk de el:gr en-GB:uk es et:ee fi fr hu id it ja:jp
	kk:kz ko:kr lt lv nl pl pt pt-BR:pb ro ru sk sl:si sv:se tr uk:ua zh"
for lang in ${LANGUAGES}; do
	IUSE+=" l10n_${lang%:*}"
done
unset lang

# libcurl is linked statically; libgtk-3, libpango, libfontconfig and libcups
# are dlopen()ed.  The binaries carry RPATH=$ORIGIN/dpf3 for their bundled
# libraries, so the RPATH must be kept.
RDEPEND="
	app-misc/ca-certificates
	dev-libs/glib:2
	media-libs/fontconfig
	media-libs/gst-plugins-base:1.0
	media-libs/gstreamer:1.0
	media-libs/libglvnd[X]
	virtual/zlib:=
	x11-libs/gtk+:3[X]
	x11-libs/libX11
	x11-libs/libXext
	x11-libs/libXmu
	x11-libs/libXrandr
	x11-libs/libXrender
	x11-libs/pango
	cups? ( net-print/cups )
"
BDEPEND="app-arch/xz-utils"

QA_PREBUILT="opt/${PN}/*"

src_unpack() {
	default
	# The inner archive is XZ-compressed despite its .tar.lzma suffix, which
	# unpack() would hand to "lzma -d" (legacy format only).
	mkdir "${S}" || die
	tar -xJf "office${MY_GEN}.tar.lzma" -C "${S}" || die
	rm "office${MY_GEN}.tar.lzma" installsmoffice || die
}

src_prepare() {
	default

	local lang suffix
	for lang in ${LANGUAGES}; do
		use "l10n_${lang%:*}" && continue
		suffix=${lang#*:}
		rm {textmaker,planmaker,presentations}_"${suffix}".dwr || die
	done
}

# <binary> <prefix of its icons and .dsk file> <window class> <name>
softmaker_install_app() {
	local app=${1} prefix=${2} class=${3} name=${4} size

	newbin - "${PN}-${app}" <<-EOF
		#!/bin/sh
		exec "${EPREFIX}/opt/${PN}/${app}" "\$@"
	EOF
	dosym "${PN}-${app}" "/usr/bin/${app}${MY_GEN:2}"

	for size in 16 24 32 48 64 128 256 512; do
		newicon -s "${size}" "icons/${prefix}_${size}.png" "${PN}-${app}.png"
	done

	# The .dsk files are upstream's menu entries without the keys its installer
	# appends; these are the same keys, pointed at our launcher and icon.
	{
		grep . "mime/${prefix}${MY_GEN:2}.dsk" || die
		cat <<-EOF || die
			Name=SoftMaker ${name} ${MY_GEN}
			Icon=${PN}-${app}
			TryExec=${PN}-${app}
			Exec=${PN}-${app} %F
			StartupWMClass=${class}
		EOF
	} > "${T}/${PN}-${app}.desktop" || die
	domenu "${T}/${PN}-${app}.desktop"
}

src_install() {
	softmaker_install_app planmaker pml pm PlanMaker
	softmaker_install_app presentations prl pr Presentations
	softmaker_install_app textmaker tml tm TextMaker
	# In place of the plain launcher: this one also opens slide show files.
	dobin "${FILESDIR}/${PN}-presentations"

	insinto /usr/share/mime/packages
	doins "mime/${PN}-${MY_GEN}.xml"

	# mime/ holds upstream's own installer helpers.
	rm -r mime || die
	insinto "/opt/${PN}"
	doins -r .
	fperms +x "/opt/${PN}"/{planmaker,presentations,smftutil,textmaker}
}

pkg_postinst() {
	xdg_pkg_postinst

	elog "SoftMaker Office ${MY_GEN} is commercial software. It can be tried for 30"
	elog "days; after that it needs a purchased product key:"
	elog "  https://www.softmaker.com/en/products/softmaker-office-${MY_GEN}"

	# Revisions of the 2024 generation stay below 1500.
	local v
	for v in ${REPLACING_VERSIONS}; do
		ver_test "${v}" -lt 1500 || continue
		ewarn "This replaces SoftMaker Office 2024 with the ${MY_GEN} generation."
		ewarn "Your 2024 product key may not activate it. SoftMaker sells an"
		ewarn "upgrade at a lower price to owners of 2024, 2021 and 2018:"
		ewarn "  https://www.softmaker.com/en/products/softmaker-office-${MY_GEN}"
		ewarn "This overlay no longer has 2024. SoftMaker still offers it at"
		ewarn "  https://www.softmaker.com/en/support/installation/linux/office-2024"
		ewarn "The commands textmaker24, planmaker24 and presentations24 are now"
		ewarn "textmaker${MY_GEN:2}, planmaker${MY_GEN:2} and presentations${MY_GEN:2}."
		break
	done
}
