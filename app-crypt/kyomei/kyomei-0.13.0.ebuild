# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module systemd

DESCRIPTION="A credential keyring for Claude Code: refresh tokens stay, access tokens go out"
HOMEPAGE="https://github.com/zeo-workspace/kyomei"
# Since 0.4.0 go.mod requires golang.org/x/{crypto,sys,term}, and since 0.8.0
# github.com/godbus/dbus/v5; upstream ships their module sources as a release
# asset built per go-module.eclass (since 0.13.0 by scripts/build-deps.sh).
# Releases are signed since 0.13.0. The SHA-256 of the key's DER form, to check a
# download by a road that is not upstream's GitHub (SECURITY.md):
# b9be1b97ad15f62d206bf7aa8114404f8bb28799afbce01f5b5cb32611690f8b
SRC_URI="
	https://github.com/zeo-workspace/kyomei/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/zeo-workspace/kyomei/releases/download/v${PV}/${P}-deps.tar.xz
"

# kyomei itself; BSD for the statically linked golang.org/x modules, BSD-2
# for godbus.
LICENSE="Apache-2.0 BSD BSD-2"
SLOT="0"
KEYWORDS="~amd64"
IUSE="backup test"
RESTRICT="!test? ( test )"

# The arbiter Worker's tests run its JavaScript under node.
BDEPEND="
	>=dev-lang/go-1.26.0:=
	test? ( net-libs/nodejs )
"
# `kyomei add` runs `claude auth login` in a scratch configuration directory.
RDEPEND="
	dev-util/claude-code
	backup? ( net-misc/rclone )
"

DOCS=(
	README.md SECURITY.md CHANGELOG.md
	docs/TEAM-COORDINATOR-PROPOSAL.md docs/TEAM-MEMBER-PROPOSAL.md
	docs/ACTIVE-AUTO-SWAP-PROPOSAL.md
)

src_compile() {
	# CGO_ENABLED=0 is what upstream ships (README "Build").
	CGO_ENABLED=0 ego build -trimpath \
		-ldflags "-X main.version=${PV}" \
		-o bin/ ./cmd/...
}

src_test() {
	# Not the root package: it holds the maintainer's own gates (staticcheck,
	# gitleaks, opengrep) and the tests of the release signature, which need
	# cosign. The tests that need a dbus-daemon or rclone skip themselves when
	# the binary is absent; none reaches a real keyring or the network.
	ego test ./cmd/... ./internal/...
}

src_install() {
	dobin bin/kyomei bin/kyomeid bin/kyomei-hook
	systemd_douserunit contrib/systemd/kyomei-redeliver.{service,timer}
	systemd_douserunit contrib/systemd/kyomeid.service
	systemd_douserunit contrib/systemd/kyomei-pull.service
	systemd_douserunit contrib/systemd/kyomei-standby.service
	einstalldocs
}

pkg_postinst() {
	elog "Add an account with: kyomei add --alias <name>"
	elog "Rewrite badges, read usage and swap accounts at their thresholds (per user):"
	elog "  systemctl --user enable --now kyomei-redeliver.timer"
	elog "Zeo picks accounts in Settings > AI > Claude Accounts (kyomei)."
	elog
	elog "Team coordinator (optional): kyomeid.service on the machine that holds"
	elog "the vault, kyomei-pull.service on each member; see"
	elog "  ${EROOT}/usr/share/doc/${PF}/TEAM-COORDINATOR-PROPOSAL.md*"

	elog
	elog "A member machine keeps its keys in the desktop keyring (Secret Service);"
	elog "join with --store-file on a machine without one."
	elog "Vault backup to an rclone remote (USE=backup): kyomei backup setup --to REMOTE ..."

	local v
	for v in ${REPLACING_VERSIONS}; do
		if ver_test "${v}" -lt 0.13.0; then
			elog "kyomei 0.13.0: a kyomei stopped in the middle of a renewal no longer"
			elog "loses the account's login. An account whose plan ended is left alone,"
			elog "and \`kyomei quota\` ends with when each plan's accounts are all full."
			elog "\`kyomei claude-settings\` has two choices for Claude Code, both off."
			elog "Restart running services after the update:"
			elog "  systemctl --user try-restart kyomeid.service kyomei-pull.service"
		fi
		if ver_test "${v}" -lt 0.12.0; then
			elog "kyomei 0.12.0: from three days before an account's login ends, the"
			elog "desktop is told once a day; \`kyomei add\` renews it."
			elog "\`kyomei hold --config-dir DIR --for 4h\` keeps a folder on its account,"
			elog "and \`kyomei prune\` lists the records of folders that are gone."
			elog "Restart running services after the update:"
			elog "  systemctl --user try-restart kyomeid.service kyomei-pull.service"
		fi
		if ver_test "${v}" -lt 0.11.0; then
			elog "kyomei 0.11.0: the automatic swap never picks an account with paid"
			elog "extra usage on, or not known to be off. Members read that from the"
			elog "coordinator, so update the machine that runs kyomeid first; until then"
			elog "a 0.11.0 member's automatic swap finds no account to go to."
			elog "To allow it for one folder: kyomei policy --config-dir DIR --allow-extra-usage"
			elog "Restart running services after the update:"
			elog "  systemctl --user try-restart kyomeid.service kyomei-pull.service"
		fi
		if ver_test "${v}" -lt 0.10.1; then
			elog "kyomei 0.10.1: \`kyomei bind --own-login\` and \`kyomei remove\` take"
			elog "the badge out of the folder. Restart running services to use it:"
			elog "  systemctl --user try-restart kyomeid.service kyomei-pull.service"
		fi
		if ver_test "${v}" -lt 0.10.0; then
			elog "kyomei 0.10.0: \`kyomei restore --host REF\` gives ~/.claude REF's full"
			elog "login back (the way out of the first \`switch\`), and \`kyomei move-dir"
			elog "OLD NEW --apply\` re-keys kyomei's records when a folder moves."
			elog "Zeo 0.63.0 and newer call both."
		fi
		if ver_test "${v}" -lt 0.9.2; then
			elog "kyomei 0.9.2: a folder following the active account no longer swaps on"
			elog "a policy of its own; it moves when the host does. Set the swap on the"
			elog "host's folder:  kyomei policy --config-dir ~/.claude --five-hour 90 --weekly 90"
			elog "\`kyomei status\` lists any policy that cannot act, with the command that fixes it."
		fi
		if ver_test "${v}" -lt 0.9.1; then
			elog "kyomei 0.9.1: \`kyomei status\` exits 1 when a team folder's badge has"
			elog "expired or no \`kyomei pull --watch\` has run in ten minutes, and says"
			elog "how to fix it. On a member machine, keep the watch running:"
			elog "  systemctl --user enable --now kyomei-pull.service"
		fi
		if ver_test "${v}" -lt 0.9.0; then
			elog "kyomei 0.9.0 keeps which account each folder uses, and the disabled"
			elog "accounts, in ~/.local/share/kyomei/placement.json beside the vault."
			elog "Zeo 0.61.0 and newer move their own account choices there once, on"
			elog "first start, and read them from kyomei from then on."
		fi
		if ver_test "${v}" -lt 0.8.0; then
			ewarn "kyomei 0.8.0 raises the team protocol: the coordinator and every"
			ewarn "member must run 0.8.0 or newer, and a 0.7.0 peer on either side is"
			ewarn "refused with a message telling it to upgrade. After upgrading:"
			ewarn "  systemctl --user daemon-reload"
			ewarn "  systemctl --user restart kyomeid.service      (coordinator)"
			ewarn "  systemctl --user restart kyomei-pull.service  (members)"
			ewarn "\`kyomei team revoke\` now ends the member's badges by default"
			ewarn "(--keep-badges for the old behaviour)."
		fi
		if ver_test "${v}" -lt 0.5.0; then
			ewarn "Since 0.5.0 kyomei-redeliver.timer runs \`kyomei tick\` every minute"
			ewarn "(redeliver, read usage, swap). Run: systemctl --user daemon-reload"
		fi
		if ver_test "${v}" -lt 0.4.0; then
			ewarn "kyomei 0.3.0 drops 0.4.0's vault fields (team members, epoch,"
			ewarn "exported accounts) when it writes the vault. Make sure no other"
			ewarn "machine or container writes this vault with 0.3.0."
			break
		fi
	done
}
