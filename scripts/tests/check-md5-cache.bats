#!/usr/bin/env bats
#
# check-md5-cache.sh, alone and through the pre-commit hook. Each test runs in
# a private repository with a copy of the scripts and two small packages, so
# neither the checkout nor the host's ::gentoo is involved. egencache is a
# double that writes the one field the check reads.

bats_require_minimum_version 1.5.0

TREE=${BENTOO_TREE:-$(cd "$BATS_TEST_DIRNAME/../.." && pwd -P)}

setup() {
  # git exports these to a hook: a suite started by one must not inherit them.
  unset GIT_DIR GIT_INDEX_FILE GIT_WORK_TREE GIT_PREFIX
  export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
  R=$BATS_TEST_TMPDIR/repo
  mkdir -p "$R/scripts" "$R/profiles" "$BATS_TEST_TMPDIR/bin" "$BATS_TEST_TMPDIR/gentoo"
  cp -- "$TREE/scripts/check-md5-cache.sh" "$TREE/scripts/pre-commit-hook.sh" "$R/scripts/"
  printf '#!/bin/sh\nexit 0\n' >"$R/scripts/check-autoupdate-damage.sh"
  chmod +x "$R/scripts/"*.sh
  echo bentoo >"$R/profiles/repo_name"
  ebuild app-misc/foo 1.0
  ebuild app-misc/bar 2.0
  entry app-misc/foo 1.0
  entry app-misc/bar 2.0

  cat >"$BATS_TEST_TMPDIR/bin/egencache" <<'SH'
#!/usr/bin/env bash
# Usage as the script calls it: --update --repo N --repositories-configuration C pkg...
printf '%s\n' "$@" >"$BATS_TEST_TMPDIR/egencache.args"
root=$(sed -n '/^\[bentoo\]/,$ s/^location = //p' <<<"$5")
for pkg in "${@:6}"; do
  mkdir -p "$root/metadata/md5-cache/${pkg%/*}"
  for e in "$root/$pkg"/*.ebuild; do
    grep -q BROKEN "$e" && { echo "Error processing $e, continuing"; continue; }
    pf=${e##*/}
    printf '_md5_=%s\n' "$(md5sum <"$e" | cut -d' ' -f1)" >"$root/metadata/md5-cache/${pkg%/*}/${pf%.ebuild}"
  done
done
SH
  chmod +x "$BATS_TEST_TMPDIR/bin/egencache"
  export PATH="$BATS_TEST_TMPDIR/bin:$PATH" GENTOO_REPO="$BATS_TEST_TMPDIR/gentoo" BATS_TEST_TMPDIR

  git -C "$R" init -q -b master
  git -C "$R" config user.name bats
  git -C "$R" config user.email bats@localhost
  git -C "$R" add -A
  git -C "$R" commit -qm baseline
}

# ebuild <cat/pkg> <version> [line] -- write an ebuild.
ebuild() {
  mkdir -p "$R/$1"
  printf 'EAPI=8\nSLOT="0"\n%s\n' "${3-}" >"$R/$1/${1##*/}-$2.ebuild"
}

# entry <cat/pkg> <version> -- write the entry its ebuild on disk calls for.
entry() {
  mkdir -p "$R/metadata/md5-cache/${1%/*}"
  printf 'EAPI=8\nSLOT=0\n_md5_=%s\n' "$(md5sum <"$R/$1/${1##*/}-$2.ebuild" | cut -d' ' -f1)" \
    >"$R/metadata/md5-cache/$1-$2"
}

check() { run -"$1" "$R/scripts/check-md5-cache.sh" "${@:2}"; }

# bump -- foo 1.0 -> 1.1 as a careless hand does it: staged, cache forgotten.
bump() {
  git -C "$R" mv app-misc/foo/foo-1.0.ebuild app-misc/foo/foo-1.1.ebuild
}

@test "a tree in step passes, staged or whole" {
  check 0
  [ -z "$output" ]
  check 0 --staged
  [ -z "$output" ]
}

@test "a bump that forgets the cache is refused: missing entry and orphan" {
  bump
  check 1 --staged
  [[ $output == *"missing   app-misc/foo-1.1"* ]]
  [[ $output == *"orphan    app-misc/foo-1.0"* ]]
  [[ $output == *"scripts/check-md5-cache.sh --staged --fix"* ]]
}

@test "a bump that carries its entry passes" {
  bump
  git -C "$R" mv metadata/md5-cache/app-misc/foo-1.0 metadata/md5-cache/app-misc/foo-1.1
  check 0 --staged
}

@test "an ebuild edited under the same version leaves its entry stale" {
  ebuild app-misc/foo 1.0 '# edited'
  git -C "$R" add app-misc
  check 1 --staged
  [[ $output == *"stale     app-misc/foo-1.0"* ]]
}

@test "the index is judged: an entry on disk but not staged is still missing" {
  ebuild app-misc/foo 1.1
  git -C "$R" add app-misc
  entry app-misc/foo 1.1
  check 1 --staged
  [[ $output == *"missing   app-misc/foo-1.1"* ]]
}

@test "the index is judged: an edit that is not staged does not count" {
  ebuild app-misc/foo 1.0 '# work in progress'
  check 0 --staged
  check 0
}

@test "--staged leaves alone what the commit does not touch" {
  git -C "$R" rm -q --cached metadata/md5-cache/app-misc/bar-2.0
  git -C "$R" commit -qm 'bar loses its entry'
  ebuild app-misc/foo 1.1
  entry app-misc/foo 1.1
  git -C "$R" add app-misc metadata/md5-cache/app-misc/foo-1.1
  check 0 --staged
  check 1
  [[ $output == *"missing   app-misc/bar-2.0"* ]]
  [[ $output != *foo* ]]
}

@test "a package removed with its entries passes" {
  git -C "$R" rm -rq app-misc/foo metadata/md5-cache/app-misc/foo-1.0
  check 0 --staged
}

@test "an entry staged without its ebuild is told apart from an orphan" {
  ebuild app-misc/foo 1.1
  entry app-misc/foo 1.1
  git -C "$R" add metadata
  check 1 --staged --fix
  [[ $output == *"unstaged  app-misc/foo-1.1"* ]]
  [ -f "$R/metadata/md5-cache/app-misc/foo-1.1" ]
}

@test "--fix regenerates, removes the orphan and stages both" {
  bump
  check 0 --staged --fix
  [[ $output == *"2 of 2 fixed and staged"* ]]
  check 0 --staged
  check 0
  [ ! -e "$R/metadata/md5-cache/app-misc/foo-1.0" ]
  # Only the package at fault, in this checkout, against this ::gentoo.
  run -0 tail -n 1 "$BATS_TEST_TMPDIR/egencache.args"
  [ "$output" = app-misc/foo ]
  grep -qxF "location = $R" "$BATS_TEST_TMPDIR/egencache.args"
  grep -qxF "location = $GENTOO_REPO" "$BATS_TEST_TMPDIR/egencache.args"
}

@test "--fix reports an ebuild egencache could not source, and its log" {
  ebuild app-misc/foo 1.1 '# BROKEN'
  git -C "$R" add app-misc
  check 1 --staged --fix
  [[ $output == *"Error processing"* ]]
  [[ $output == *"0 of 1 fixed"* ]]
  [[ $output == *"missing   app-misc/foo-1.1"* ]]
}

@test "--fix without egencache or ::gentoo is an environment problem" {
  bump
  GENTOO_REPO=$BATS_TEST_TMPDIR/nowhere check 2 --fix
  [[ $output == *"no ::gentoo tree"* ]]
}

@test "an .ebuild outside its package directory is not an ebuild" {
  mkdir -p "$R/scripts/tests"
  echo x >"$R/scripts/tests/fixture-1.ebuild"
  git -C "$R" add scripts
  check 0 --staged
  check 0
}

@test "a git that fails is an error, not a pass" {
  rm -rf "$R/.git"
  check 2
  [[ $output == *"git ls-files failed"* ]]
}

@test "an unknown option is refused" {
  check 2 --everything
  [[ $output == usage:* ]]
}

# --- through the hook, as git runs it ----------------------------------------

install_hook() { ln -sf ../../scripts/pre-commit-hook.sh "$R/.git/hooks/pre-commit"; }

@test "hook: git commit is refused, then accepted once fixed" {
  install_hook
  bump
  run -1 git -C "$R" commit -m bump
  [[ $output == *"missing   app-misc/foo-1.1"* ]]
  check 0 --staged --fix
  run -0 git -C "$R" commit -m bump
}

@test "hook: a linked worktree is judged on its own index" {
  install_hook
  W=$BATS_TEST_TMPDIR/linked
  git -C "$R" worktree add -q -b other "$W"
  bump # staged in the main checkout only
  git -C "$W" mv app-misc/bar/bar-2.0.ebuild app-misc/bar/bar-2.1.ebuild
  run -1 git -C "$W" commit -m bump
  [[ $output == *"missing   app-misc/bar-2.1"* ]]
  [[ $output != *foo* ]]
}

@test "hook: a branch older than the check commits, and says it was skipped" {
  install_hook
  W=$BATS_TEST_TMPDIR/linked
  git -C "$R" rm -q --cached scripts/check-md5-cache.sh
  git -C "$R" commit -q --no-verify -m 'before the check'
  git -C "$R" worktree add -q -b old "$W"
  git -C "$W" mv app-misc/bar/bar-2.0.ebuild app-misc/bar/bar-2.1.ebuild
  run -0 git -C "$W" commit -m bump
  [[ $output == *"SKIP md5-cache"* ]]
}
