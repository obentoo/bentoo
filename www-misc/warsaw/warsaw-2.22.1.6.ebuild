# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit systemd unpacker

DESCRIPTION="Banking security software by Topaz OFD for South American financial services"
HOMEPAGE="https://www.topaz.com.br/ofd/index.php"
# The URL has no version in it: once upstream replaces the file, the digest stops
# matching. The Banco do Brasil .run this used to fetch stopped at 2.21.5-1.
SRC_URI="https://cloud.gastecnologia.com.br/gas/diagnostico/warsaw_setup_64.deb -> ${P}.deb"
S="${WORKDIR}"

LICENSE="GPL-3+"
SLOT="0"
KEYWORDS="-* ~amd64"

RESTRICT="bindist mirror strip"

QA_PREBUILT="*"
# Resolved by the link src_install makes, which no package owns as a soname.
REQUIRES_EXCLUDE="libcurl-gnutls.so.4"

BDEPEND="
	$(unpacker_src_uri_depends)
	dev-util/patchelf
"

RDEPEND="
	dev-lang/python:*
	dev-libs/nss
	gnome-extra/zenity
	media-libs/fontconfig
	net-misc/curl[ssl]
	sys-apps/dbus
	sys-fs/e2fsprogs
	sys-process/procps
	x11-libs/libX11
	x11-libs/libXcursor
	x11-libs/libXfixes
	x11-libs/libXft
	x11-libs/libXinerama
	x11-libs/libXrender
"

src_install() {
	exeinto /usr/local/bin/warsaw
	doexe usr/local/bin/warsaw/core
	doexe usr/local/bin/warsaw/sysdss
	doexe usr/local/bin/warsaw/wsupdsl

	exeinto /usr/local/lib/warsaw
	doexe usr/local/lib/warsaw/*.so
	# wsftdl.so needs Debian's GnuTLS build of libcurl, which Gentoo does not
	# have; the five curl_easy_* functions it calls exist in any build. The link
	# leaves the module unmodified, and has to be in the loader's built-in path:
	# ld.so.cache lists it under its target's soname, not under this name.
	dosym libcurl.so.4 /usr/$(get_libdir)/libcurl-gnutls.so.4

	insinto /usr/local/etc/warsaw
	doins usr/local/etc/warsaw/*

	dobin usr/bin/warsaw

	sed -i 's|/var/run/core.pid|/run/core.pid|' lib/systemd/system/warsaw.service || die
	systemd_dounit lib/systemd/system/warsaw.service

	doinitd etc/init.d/warsaw

	gunzip usr/share/man/man1/warsaw.1.gz || die
	doman usr/share/man/man1/warsaw.1

	insinto /usr/share/fonts/truetype
	doins usr/local/share/fonts/truetype/dbldwrsw.ttf

	insinto /usr/share/locale/pt_BR/LC_MESSAGES
	doins usr/share/locale/pt_BR/LC_MESSAGES/warsaw.mo

	dodoc usr/share/doc/warsaw/copyright
}

src_prepare() {
	default
	patchelf --set-execstack usr/local/bin/warsaw/core || die "patchelf --set-execstack failed"
}

pkg_postinst() {
	chattr +i "${EROOT}/usr/local/bin/warsaw/core" 2>/dev/null
	chattr +a "${EROOT}/usr/local/bin/warsaw/" 2>/dev/null

	elog "Warsaw has been installed. To start the service:"
	elog "  OpenRC: rc-service warsaw start"
	elog "  systemd: systemctl start warsaw"
	elog ""
	elog "To enable at boot:"
	elog "  OpenRC: rc-update add warsaw default"
	elog "  systemd: systemctl enable warsaw"
	elog ""
	elog "After starting, complete your bank setup at:"
	elog "  Banco do Brasil: https://seg.bb.com.br"
	elog "  Caixa Econômica Federal: https://imagem.caixa.gov.br/asc/diagnostico.htm"
	elog "  Sicredi: https://www.sicredi.com.br/diagnostico/html/modulo/index.html"
}

pkg_prerm() {
	chattr -i "${EROOT}/usr/local/bin/warsaw/core" 2>/dev/null
	chattr -a "${EROOT}/usr/local/bin/warsaw/" 2>/dev/null
}
