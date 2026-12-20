# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CHROMIUM_LANGS="af am ar bg bn ca cs da de el en-GB es es-419 et fa fi fil fr gu he
	hi hr hu id it ja kn ko lt lv ml mr ms nb nl pl pt-BR pt-PT ro ru sk sl sr
	sv sw ta te th tr uk ur vi zh-CN zh-TW"

inherit chromium-2 desktop pax-utils unpacker xdg

# Internally the app is "sand": Cursor's download API answers for that name.
# curl -s https://api2.cursor.sh/updates/api/download/stable/linux-x64/sand | jq -r .commitSha
BUILD_ID="ca06e62d39cec89bf1a79e14035cdf8ff12a959e"
DESCRIPTION="Grok Bot, xAI's desktop agent that uses your apps and accounts to finish tasks"
HOMEPAGE="https://grok.com/bot"
SRC_URI="
	amd64? (
		https://downloads.cursor.com/grokbot/stable/${BUILD_ID}/linux/x64/grok-bot_${PV}_amd64.deb
			-> ${P}-amd64.deb
	)
"
S="${WORKDIR}"

# The .deb declares "License: unknown"; the app is proprietary (xAI terms of
# service). LICENSE.electron.txt and LICENSES.chromium.html cover the runtime.
LICENSE="all-rights-reserved"
SLOT="0"
KEYWORDS="-* ~amd64"
IUSE="wayland"
RESTRICT="bindist mirror strip"

# NEEDED of the main binary and the bundled .node addons, plus what Electron
# and the .deb Depends load at runtime (libsecret, libnotify, libXtst, libuuid).
RDEPEND="
	>=app-accessibility/at-spi2-core-2.46.0:2
	app-crypt/libsecret
	app-misc/ca-certificates
	dev-libs/expat
	dev-libs/glib:2
	dev-libs/nspr
	dev-libs/nss
	media-libs/alsa-lib
	media-libs/mesa[gbm(+)]
	net-print/cups
	sys-apps/dbus
	sys-apps/util-linux
	virtual/libudev
	x11-libs/cairo
	x11-libs/gtk+:3
	x11-libs/libnotify
	x11-libs/libX11
	x11-libs/libxcb
	x11-libs/libXcomposite
	x11-libs/libXdamage
	x11-libs/libXext
	x11-libs/libXfixes
	x11-libs/libxkbcommon
	x11-libs/libXrandr
	x11-libs/libXScrnSaver
	x11-libs/libXtst
	x11-libs/pango
	x11-misc/xdg-utils
"

QA_PREBUILT="*"

GROK_SRC="opt/Grok Bot"

src_prepare() {
	default

	pushd "${GROK_SRC}/locales" >/dev/null || die
	chromium_remove_language_paks
	popd >/dev/null || die

	# Only meaningful on hosts running AppArmor, and it targets the upstream
	# path with a space; nothing reads it from /opt.
	rm "${GROK_SRC}/resources/apparmor-profile" || die
}

src_install() {
	# The upstream path has a space; install under a plain one.
	dodir /opt/grok-bot
	cp -ar "${GROK_SRC}/." "${ED}/opt/grok-bot/" || die

	fperms 4711 /opt/grok-bot/chrome-sandbox
	pax-mark m /opt/grok-bot/grok-bot

	local flags=()
	use wayland && flags+=( --ozone-platform-hint=auto --enable-wayland-ime )

	# The app updates itself in place by default. /opt is not writable by
	# users and Portage owns the files, so updates are off unless the user
	# sets SAND_DISABLE_UPDATES to anything other than 1.
	newbin - grok-bot <<-EOF
		#!/bin/sh
		: "\${SAND_DISABLE_UPDATES:=1}"
		export SAND_DISABLE_UPDATES
		exec "${EPREFIX}/opt/grok-bot/grok-bot" ${flags[*]} "\$@"
	EOF

	domenu usr/share/applications/grok-bot.desktop

	local size
	for size in 16 24 32 48 64 128 256 512; do
		doicon -s "${size}" "usr/share/icons/hicolor/${size}x${size}/apps/grok-bot.png"
	done
}
