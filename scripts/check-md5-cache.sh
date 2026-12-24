#!/usr/bin/env bash
# Assert that metadata/md5-cache is in step with the ebuilds.
#
#     scripts/check-md5-cache.sh [--staged] [--fix]
#
# `bentoo overlay autoupdate --apply` regenerates the entries of what it bumps.
# A bump made by hand has to do that itself and mostly did not: 245 of the 681
# commits that touched an ebuild between 2026-10-25 and 2026-12-24 left the
# cache behind. Nothing fails when it happens, so it went unseen:
#
#   missing  -- the ebuild has no entry. Every machine sources it instead, and
#               autoupdate's reverse-dependency gate, which reads this cache,
#               judges the package by the entry of the version it replaced.
#   stale    -- the entry is of another revision of the ebuild (`_md5_`), and
#               Portage discards it: the same as missing.
#   orphan   -- an entry whose ebuild is gone. Nothing else ever removes it.
#   unstaged -- an entry in the index whose ebuild is only on disk.
#
# The index is judged, not the working tree: it is what a commit records.
# --staged limits it to the ebuilds and entries the commit touches, so a commit
# never answers for a package it leaves alone; without it, the whole overlay.
#
# --fix regenerates the missing and stale entries with egencache, from the
# ebuilds on disk, removes the orphans, stages both and judges again.
#
# Not covered: an entry also goes stale when an eclass its ebuild inherits
# changes. Portage notices by itself (`_eclasses_`) and sources the ebuild.
#
# Env:  GENTOO_REPO=<path>  the ::gentoo tree, for --fix (/var/db/repos/gentoo)
# Exit: 0 in step · 1 out of step · 2 usage or environment problem.

set -euo pipefail

# From this script's own path, never `git rev-parse --show-toplevel`: git runs
# the hook of a linked worktree with GIT_DIR set, and rev-parse then answers
# with whatever directory it stands in.
REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
CACHE=metadata/md5-cache
GENTOO_REPO=${GENTOO_REPO:-/var/db/repos/gentoo}
SCOPE=all
FIX=no

die() {
	printf 'check-md5-cache: %s\n' "$*" >&2
	exit 2
}

for arg in "$@"; do
	case "${arg}" in
	--staged) SCOPE=staged ;;
	--fix) FIX=yes ;;
	*)
		printf 'usage: %s [--staged] [--fix]\n' "${0##*/}" >&2
		exit 2
		;;
	esac
done

TMP=$(mktemp -d)
trap 'rm -rf -- "${TMP}"' EXIT

# All three are keyed by <category>/<name>-<version>.
declare -A EBUILDS ENTRIES # the path in the index
declare -A BAD             # missing | stale | orphan | unstaged

# _cpv <path> -- the key of the ebuild or entry at that path, into CPV. False
# for any other path, such as an .ebuild outside its package directory.
_cpv() {
	if [[ $1 =~ ^${CACHE}/([^/]+/[^/]+)$ ]]; then
		CPV=${BASH_REMATCH[1]}
	elif [[ $1 =~ ^([^/]+)/([^/]+)/([^/]+)\.ebuild$ &&
		${BASH_REMATCH[3]} == "${BASH_REMATCH[2]}"-* ]]; then
		CPV=${BASH_REMATCH[1]}/${BASH_REMATCH[3]}
	else
		return 1
	fi
}

# judge -- fill BAD from the index.
judge() {
	local path sum
	local -A want=() recorded=()
	EBUILDS=() ENTRIES=() BAD=()

	# Through files, not process substitution: a git that fails must stop the
	# check, never read as "nothing to judge".
	git -C "${REPO}" ls-files -z -- '*.ebuild' "${CACHE}" >"${TMP}/index" ||
		die "git ls-files failed in ${REPO}"
	while IFS= read -r -d '' path; do
		_cpv "${path}" || continue
		if [[ ${path} == *.ebuild ]]; then EBUILDS[${CPV}]=${path}; else ENTRIES[${CPV}]=${path}; fi
	done <"${TMP}/index"

	if [[ ${SCOPE} == staged ]]; then
		git -C "${REPO}" diff --cached --no-renames --name-only -z -- '*.ebuild' "${CACHE}" \
			>"${TMP}/scope" || die "git diff --cached failed in ${REPO}"
	else
		cp -- "${TMP}/index" "${TMP}/scope"
	fi
	while IFS= read -r -d '' path; do
		if _cpv "${path}"; then want[${CPV}]=1; fi
	done <"${TMP}/scope"

	: >"${TMP}/ebuilds"
	: >"${TMP}/entries"
	for CPV in "${!want[@]}"; do
		if [[ -n ${EBUILDS[${CPV}]-} && -n ${ENTRIES[${CPV}]-} ]]; then
			printf '%s\0' "${EBUILDS[${CPV}]}" >>"${TMP}/ebuilds"
			printf '%s\0' "${ENTRIES[${CPV}]}" >>"${TMP}/entries"
		elif [[ -n ${EBUILDS[${CPV}]-} ]]; then
			BAD[${CPV}]=missing
		elif [[ -z ${ENTRIES[${CPV}]-} ]]; then
			: # both removed
		elif compgen -G "${REPO}/${CPV%%/*}/*/${CPV#*/}.ebuild" >/dev/null; then
			BAD[${CPV}]=unstaged
		else
			BAD[${CPV}]=orphan
		fi
	done

	# Where both exist, compare the ebuild's md5 with the one its entry records,
	# on copies of the indexed files.
	[[ -s ${TMP}/ebuilds ]] || return 0
	rm -rf -- "${TMP}/tree"
	cat -- "${TMP}/ebuilds" "${TMP}/entries" |
		git -C "${REPO}" checkout-index -z --stdin --prefix="${TMP}/tree/" ||
		die "git checkout-index failed in ${REPO}"
	# shellcheck disable=SC2016 # awk's fields, not the shell's
	(cd "${TMP}/tree" && xargs -0 awk -F= '$1 == "_md5_" { print $2 "  " FILENAME }' <"${TMP}/entries") >"${TMP}/recorded"
	(cd "${TMP}/tree" && xargs -0 md5sum -- <"${TMP}/ebuilds") >"${TMP}/actual"
	while read -r sum path; do
		_cpv "${path}" && recorded[${CPV}]=${sum}
	done <"${TMP}/recorded"
	while read -r sum path; do
		_cpv "${path}"
		if [[ ${recorded[${CPV}]-} != "${sum}" ]]; then BAD[${CPV}]=stale; fi
	done <"${TMP}/actual"
}

fix() {
	local cpv name conf
	local -A pkgs=()
	for cpv in "${!BAD[@]}"; do
		case ${BAD[${cpv}]} in
		missing | stale) pkgs[${EBUILDS[${cpv}]%/*}]=1 ;;
		orphan) git -C "${REPO}" rm -qf -- "${CACHE}/${cpv}" ;;
		esac
	done
	((${#pkgs[@]})) || return 0

	command -v egencache >/dev/null || die "egencache (sys-apps/portage) is not on PATH"
	[[ -d ${GENTOO_REPO} ]] || die "no ::gentoo tree at ${GENTOO_REPO}: set GENTOO_REPO"
	name=$(<"${REPO}/profiles/repo_name")
	# The repository is given by path: by name, egencache resolves it to the
	# synced copy Portage reads and rewrites the cache of that one.
	printf -v conf '[DEFAULT]\nmain-repo = gentoo\n[gentoo]\nlocation = %s\n[%s]\nlocation = %s\nmasters = gentoo\n' \
		"${GENTOO_REPO}" "${name}" "${REPO}"
	egencache --update --repo "${name}" --repositories-configuration "${conf}" "${!pkgs[@]}" \
		>"${TMP}/egencache.log" 2>&1 || die "egencache failed: $(<"${TMP}/egencache.log")"
	for cpv in "${!BAD[@]}"; do
		[[ ${BAD[${cpv}]} == missing || ${BAD[${cpv}]} == stale ]] || continue
		# egencache exits 0 even when it could not source an ebuild. Judging
		# again reports that one; its log is what says why.
		if [[ -f ${REPO}/${CACHE}/${cpv} ]]; then
			git -C "${REPO}" add -- "${CACHE}/${cpv}"
		else
			cat -- "${TMP}/egencache.log" >&2
		fi
	done
}

judge
if [[ ${FIX} == yes ]] && ((${#BAD[@]})); then
	found=${#BAD[@]}
	fix
	judge
	printf 'check-md5-cache: %d of %d fixed and staged\n' "$((found - ${#BAD[@]}))" "${found}"
fi
((${#BAD[@]})) || exit 0

{
	printf 'check-md5-cache: %s is out of step with the ebuilds:\n' "${CACHE}"
	for cpv in "${!BAD[@]}"; do printf '  %-8s  %s\n' "${BAD[${cpv}]}" "${cpv}"; done | sort
	if [[ ${FIX} == no ]]; then
		printf 'Regenerate and stage the entries with:\n  scripts/check-md5-cache.sh%s --fix\n' \
			"$([[ ${SCOPE} == all ]] || printf ' --staged')"
	fi
} >&2
exit 1
