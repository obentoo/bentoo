# Gentoo parity report

Structural comparison of this overlay against `::gentoo`.
It reports where the two differ; it changes nothing.

| | |
|---|---|
| overlay | `/home/otaku/Projetos/Pessoais/bentoo-workspace/bentoo` |
| `::gentoo` | `/var/db/repos/gentoo` |
| `::gentoo` synced | Sat, 19 Dec 2026 12:36:12 +0000 |
| filter | (none - full sweep) |

## Scope

- **404 shared packages** examined - every overlay package `::gentoo` also carries.
- **245 overlay-only packages** excluded: there is no baseline to compare them against.
- **469 ebuilds** in scope, **469** with an md5-cache entry on both sides.
- **20 packages behind `::gentoo`** once live ebuilds leave the version sort.

## Result

- **331 of 404 packages diverge** on at least one axis.
- **73 packages show no divergence** on any axis compared.
- **1023 divergence rows** in total.

That headline figure is dominated by two categories and is broken
down per category below rather than reported alone.

### By verdict

| Verdict | Rows | Meaning |
|---|---:|---|
| `ALIGN` | 45 | Converge to `::gentoo` - divergence with no declared reason |
| `JUSTIFIED` | 882 | Keep - a `# BENTOO-DIVERGENCE:` tag names this axis |
| `UNDOCUMENTED` | 95 | Maintainer decides - the overlay adds something, with no tag |
| `REDUNDANT` | 1 | The overlay shadows `::gentoo` byte-for-byte, for nothing |

### By category

| Category | Packages | Diverging | `ALIGN` | `JUSTIFIED` | `UNDOCUMENTED` | `REDUNDANT` |
|---|---:|---:|---:|---:|---:|---:|
| app-accessibility | 5 | 5 | 0 | 23 | 0 | 0 |
| app-admin | 5 | 4 | 0 | 14 | 0 | 0 |
| app-arch | 1 | 1 | 1 | 1 | 1 | 0 |
| app-containers | 3 | 2 | 0 | 6 | 0 | 0 |
| app-crypt | 4 | 4 | 0 | 5 | 1 | 0 |
| app-dicts | 1 | 0 | 0 | 0 | 0 | 0 |
| app-editors | 4 | 4 | 0 | 24 | 1 | 0 |
| app-emulation | 11 | 8 | 1 | 23 | 2 | 0 |
| app-eselect | 1 | 1 | 0 | 4 | 0 | 0 |
| app-forensics | 2 | 2 | 0 | 6 | 1 | 0 |
| app-misc | 2 | 2 | 0 | 4 | 1 | 0 |
| app-mobilephone | 1 | 1 | 0 | 7 | 0 | 0 |
| app-office | 2 | 2 | 0 | 21 | 0 | 0 |
| app-portage | 1 | 1 | 0 | 4 | 0 | 0 |
| app-text | 6 | 6 | 0 | 18 | 1 | 0 |
| dev-build | 5 | 5 | 0 | 8 | 0 | 0 |
| dev-cpp | 8 | 8 | 1 | 13 | 3 | 0 |
| dev-db | 3 | 2 | 0 | 3 | 0 | 0 |
| dev-debug | 2 | 2 | 1 | 5 | 0 | 0 |
| dev-games | 1 | 1 | 1 | 1 | 0 | 0 |
| dev-java | 1 | 1 | 1 | 4 | 0 | 0 |
| dev-lang | 9 | 8 | 0 | 23 | 0 | 1 |
| dev-libs | 26 | 25 | 2 | 69 | 4 | 0 |
| dev-python | 15 | 14 | 1 | 65 | 1 | 0 |
| dev-qt | 2 | 2 | 3 | 1 | 5 | 0 |
| dev-ruby | 1 | 0 | 0 | 0 | 0 | 0 |
| dev-util | 25 | 17 | 2 | 47 | 2 | 0 |
| dev-vcs | 2 | 2 | 0 | 8 | 0 | 0 |
| gnome-base | 11 | 9 | 0 | 19 | 2 | 0 |
| gnome-extra | 11 | 11 | 0 | 11 | 5 | 0 |
| gui-apps | 1 | 1 | 0 | 0 | 1 | 0 |
| gui-libs | 5 | 5 | 0 | 7 | 1 | 0 |
| kde-plasma | 1 | 1 | 1 | 1 | 0 | 0 |
| llvm-core | 3 | 3 | 0 | 12 | 0 | 0 |
| llvm-runtimes | 6 | 6 | 0 | 12 | 0 | 0 |
| mail-mta | 1 | 1 | 0 | 4 | 0 | 0 |
| media-fonts | 2 | 2 | 0 | 1 | 1 | 0 |
| media-gfx | 11 | 10 | 4 | 45 | 0 | 0 |
| media-libs | 33 | 30 | 11 | 78 | 13 | 0 |
| media-plugins | 75 | 33 | 0 | 10 | 31 | 0 |
| media-sound | 2 | 2 | 1 | 5 | 0 | 0 |
| media-video | 4 | 4 | 0 | 20 | 0 | 0 |
| net-analyzer | 3 | 3 | 1 | 10 | 2 | 0 |
| net-firewall | 1 | 1 | 0 | 4 | 0 | 0 |
| net-im | 2 | 1 | 0 | 0 | 6 | 0 |
| net-libs | 12 | 11 | 2 | 53 | 5 | 0 |
| net-misc | 7 | 6 | 3 | 14 | 1 | 0 |
| net-print | 1 | 1 | 0 | 4 | 0 | 0 |
| net-wireless | 1 | 1 | 0 | 4 | 0 | 0 |
| sci-biology | 1 | 1 | 0 | 10 | 0 | 0 |
| sci-libs | 4 | 4 | 0 | 8 | 0 | 0 |
| sci-mathematics | 1 | 1 | 0 | 3 | 0 | 0 |
| sci-ml | 1 | 1 | 0 | 1 | 0 | 0 |
| sys-apps | 18 | 18 | 5 | 55 | 1 | 0 |
| sys-auth | 1 | 1 | 1 | 1 | 0 | 0 |
| sys-block | 1 | 1 | 0 | 3 | 0 | 0 |
| sys-cluster | 1 | 1 | 0 | 4 | 0 | 0 |
| sys-devel | 2 | 2 | 0 | 12 | 0 | 0 |
| sys-firmware | 2 | 2 | 2 | 2 | 0 | 0 |
| sys-fs | 1 | 1 | 0 | 0 | 1 | 0 |
| sys-libs | 7 | 7 | 0 | 19 | 0 | 0 |
| sys-power | 2 | 1 | 0 | 5 | 0 | 0 |
| sys-process | 2 | 1 | 0 | 5 | 0 | 0 |
| virtual | 2 | 2 | 0 | 6 | 0 | 0 |
| www-client | 1 | 1 | 0 | 3 | 0 | 0 |
| x11-base | 2 | 2 | 0 | 6 | 0 | 0 |
| x11-drivers | 1 | 1 | 0 | 2 | 0 | 0 |
| x11-libs | 6 | 6 | 0 | 7 | 0 | 0 |
| x11-misc | 3 | 2 | 0 | 4 | 0 | 0 |
| x11-themes | 2 | 2 | 0 | 1 | 2 | 0 |
| x11-wm | 1 | 1 | 0 | 4 | 0 | 0 |

### By axis

#### `BDEPEND` - 198 row(s)

#### `DEFINED_PHASES` - 13 row(s)

#### `DEPEND` - 115 row(s)

#### `EAPI` - 1 row(s)

#### `(ebuild)` - 1 row(s)

#### `files/content` - 4 row(s)

> **never promoted to UNDOCUMENTED on this axis: the difference is in a file that holds no ebuild code, so nobody can have written an addition INTO it the way the UNDOCUMENTED rule means. A tag in any ebuild of the package still justifies the row - the file cannot carry the reason, but the package can.**

#### `INHERIT` - 36 row(s)

#### `IUSE` - 142 row(s)

#### `IUSE_DEFAULTS` - 11 row(s)

#### `KEYWORDS` - 101 row(s)

#### `LICENSE` - 17 row(s)

#### `metadata.xml` - 16 row(s)

> **never promoted to UNDOCUMENTED on this axis: the difference is in a file that holds no ebuild code, so nobody can have written an addition INTO it the way the UNDOCUMENTED rule means. A tag in any ebuild of the package still justifies the row - the file cannot carry the reason, but the package can.**

#### `PATCHES` - 95 row(s)

#### `RDEPEND` - 135 row(s)

#### `REQUIRED_USE` - 124 row(s)

#### `SLOT` - 14 row(s)

## Definitionally divergent eclasses

These are overlay-local: `::gentoo` has no counterpart to compare
against, so they are recorded rather than reported as findings (R1.6).

- `gstreamer-meson` - overlay ships its own gstreamer-meson.eclass, which shadows ::gentoo's; inherited by 88 in-scope ebuild(s)
- `rpm` - overlay ships its own rpm.eclass, which shadows ::gentoo's; inherited by 4 in-scope ebuild(s)
- `brave` - overlay ships brave.eclass and ::gentoo has none; inherited by 0 in-scope ebuild(s)
- `kernel-build` - overlay ships its own kernel-build.eclass, which shadows ::gentoo's; inherited by 0 in-scope ebuild(s)
- `rust` - overlay ships its own rust.eclass, which shadows ::gentoo's; inherited by 20 in-scope ebuild(s)

## Suppressed `SLOT` rows

The two sides differ here only because they sit at different
versions and the package encodes its version in the slot. Listed
rather than dropped: a suppression nobody can audit is
indistinguishable from a comparison that broke (story 008, R1.5).

| Package | overlay | `::gentoo` | Why it was suppressed |
|---|---|---|---|
| `app-emulation/wine-staging-12.0_rc2` | `12.0_rc2` | `11.23` | component 1 is each side's own version (12.0_rc2 from 12.0_rc2, 11.23 from 11.23) |
| `app-emulation/wine-staging-12.0_rc3` | `12.0_rc3` | `11.23` | component 1 is each side's own version (12.0_rc3 from 12.0_rc3, 11.23 from 11.23) |
| `app-emulation/wine-vanilla-12.0_rc2` | `12.0_rc2` | `11.23` | component 1 is each side's own version (12.0_rc2 from 12.0_rc2, 11.23 from 11.23) |
| `app-emulation/wine-vanilla-12.0_rc3` | `12.0_rc3` | `11.23` | component 1 is each side's own version (12.0_rc3 from 12.0_rc3, 11.23 from 11.23) |
| `dev-db/mysql-9.7.4` | `9.7` | `8.4` | component 1 is each side's own version (9.7 from 9.7.4, 8.4 from 8.4.11) |
| `dev-lang/ghc-9.14.1` | `0/9.14.1` | `0/9.8.4` | component 2 is each side's own version (9.14.1 from 9.14.1, 9.8.4 from 9.8.4-r1) |
| `dev-lang/lua-5.5.1` | `5.5` | `5.4` | component 1 is each side's own version (5.5 from 5.5.1, 5.4 from 5.4.8) |
| `dev-lang/php-8.6.1` | `8.6` | `8.5` | component 1 is each side's own version (8.6 from 8.6.1, 8.5 from 8.5.14) |
| `dev-lang/rust-1.100.1` | `1.100.1` | `1.100.0` | component 1 is each side's own version (1.100.1 from 1.100.1, 1.100.0 from 1.100.0) |
| `dev-lang/rust-bin-1.100.1` | `1.100.1` | `1.100.0` | component 1 is each side's own version (1.100.1 from 1.100.1, 1.100.0 from 1.100.0) |
| `dev-libs/icu-79.1` | `0/79` | `0/78` | component 2 is each side's own version (79 from 79.1, 78 from 78.3) |
| `dev-libs/libcbor-0.15.1` | `0/0.15` | `0/0.14` | component 2 is each side's own version (0.15 from 0.15.1, 0.14 from 0.14.0) |
| `dev-libs/libixion-0.21.0` | `0/0.21` | `0/0.20` | component 2 is each side's own version (0.21 from 0.21.0, 0.20 from 0.20.0) |
| `dev-libs/liborcus-0.21.0` | `0/0.21` | `0/0.20` | component 2 is each side's own version (0.21 from 0.21.0, 0.20 from 0.20.0) |
| `dev-libs/liborcus-0.22.0` | `0/0.22` | `0/0.20` | component 2 is each side's own version (0.22 from 0.22.0, 0.20 from 0.20.0) |
| `dev-qt/qtcanvaspainter-6.11.3` | `6/6.11.3` | `6/6.12.1` | component 2 is each side's own version (6.11.3 from 6.11.3, 6.12.1 from 6.12.1) |
| `dev-util/esbuild-0.28.2` | `0.28.2` | `0.27.3` | component 1 is each side's own version (0.28.2 from 0.28.2, 0.27.3 from 0.27.3) |
| `dev-util/mdds-4.0.0` | `1/4.0` | `1/3.0` | component 2 is each side's own version (4.0 from 4.0.0, 3.0 from 3.0.0) |
| `dev-util/nvidia-cuda-toolkit-13.5.1` | `0/13.5.1` | `0/13.4.3` | component 2 is each side's own version (13.5.1 from 13.5.1, 13.4.3 from 13.4.3) |
| `media-gfx/blender-5.3.1` | `5.3` | `5.0` | component 1 is each side's own version (5.3 from 5.3.1, 5.0 from 5.0.0) |
| `media-gfx/openvdb-14.0.0` | `0/14.0` | `0/12.0` | component 2 is each side's own version (14.0 from 14.0.0, 12.0 from 12.0.1) |
| `media-libs/libcamera-0.8.0` | `0/0.8.0` | `0/0.7.0` | component 2 is each side's own version (0.8.0 from 0.8.0, 0.7.0 from 0.7.0-r1) |
| `media-libs/oidn-2.5.1` | `0/2.5.1` | `0/2.3.3` | component 2 is each side's own version (2.5.1 from 2.5.1, 2.3.3 from 2.3.3-r1) |
| `media-libs/opencolorio-2.6.0` | `0/2.6` | `0/2.4` | component 2 is each side's own version (2.6 from 2.6.0, 2.4 from 2.4.2) |
| `media-libs/opencv-5.1.0` | `0/5.1.0` | `0/4.14.0` | component 2 is each side's own version (5.1.0 from 5.1.0, 4.14.0 from 4.14.0) |
| `media-libs/openimageio-3.2.3.0` | `0/3.2` | `0/3.1` | component 2 is each side's own version (3.2 from 3.2.3.0, 3.1 from 3.1.7.0-r1) |
| `media-libs/opensubdiv-3.8.0` | `0/3.8.0` | `0/3.6.1` | component 2 is each side's own version (3.8.0 from 3.8.0, 3.6.1 from 3.6.1-r1) |
| `net-analyzer/wireshark-5.0.1` | `0/5.0.1` | `0/4.6.10` | component 2 is each side's own version (5.0.1 from 5.0.1, 4.6.10 from 4.6.10) |
| `sci-libs/dlib-20.1` | `0/20.1` | `0/20.0.1` | component 2 is each side's own version (20.1 from 20.1, 20.0.1 from 20.0.1) |
| `sci-libs/vtk-9.7.2` | `0/9.7` | `0/9.6` | component 2 is each side's own version (9.7 from 9.7.2, 9.6 from 9.6.2) |
| `virtual/dist-kernel-6.18.67` | `0/6.18.67` | `0/6.18.68` | component 2 is each side's own version (6.18.67 from 6.18.67, 6.18.68 from 6.18.68) |
| `virtual/dist-kernel-7.3.7` | `0/7.3.7` | `0/7.3.9` | component 2 is each side's own version (7.3.7 from 7.3.7, 7.3.9 from 7.3.9) |
| `virtual/dist-kernel-7.3.8` | `0/7.3.8` | `0/7.3.9` | component 2 is each side's own version (7.3.8 from 7.3.8, 7.3.9 from 7.3.9) |

## Suppressed `metadata.xml` rows

Two of the three things this file holds cannot align. The
MAINTAINER is definitional -- this overlay maintains its fork and
`::gentoo` maintains theirs, so that row would be true forever and
clearing it would mean handing the package back. A USE FLAG
DESCRIPTION shadows the `IUSE` axis, which already has a mechanism:
QA REQUIRES a description for every local flag, so adding a flag
necessarily edits this file, and reporting both counted one decision
twice. Checked against the OWN `IUSE` of each side, so a
description for a flag that side does not have is NOT suppressed -
that is a stale description, and it survives here as it does in
pkgcheck.

| Package | Why it was suppressed |
|---|---|
| `app-containers/runc` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `app-editors/qhexedit2` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `app-emulation/crossover-bin` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `app-emulation/libvirt` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `app-emulation/qemu` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `app-emulation/virtiofsd` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `app-mobilephone/scrcpy` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `app-office/libreoffice` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `app-text/calibre` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `app-text/libetonyek` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `dev-db/mysql` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `dev-db/sqlitebrowser` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `dev-lang/lua` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `dev-lang/rapydscript-ng` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `dev-python/pefile` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `dev-util/vulkan-headers` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `dev-util/vulkan-tools` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `gnome-base/gdm` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `gnome-base/gnome-desktop` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `gnome-base/gnome-session-openrc` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `gnome-base/gvfs` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `gnome-base/librsvg` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `mail-mta/proton-mail-bridge` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `media-gfx/digikam` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `media-gfx/fontforge` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `media-gfx/freecad` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `media-gfx/openvdb` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `media-libs/mesa` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `media-libs/opencv` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `media-libs/vulkan-loader` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `media-plugins/gst-plugins-meta` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `media-plugins/gst-plugins-qt6` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `media-sound/liblc3` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `media-video/vlc` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `net-im/telegram-desktop` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `net-libs/mbedtls` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `net-libs/nodejs` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `net-libs/webkit-gtk` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `sys-apps/firejail` | maintainer and/or USE flag descriptions that follow each side's own IUSE |
| `sys-devel/mold` | maintainer and/or USE flag descriptions that follow each side's own IUSE |

## Suppressed `files/` rows

A `files/` difference is not an independent divergence. An
overlay-only file is there BECAUSE a `PATCHES` or `newinitd` line
names it, and that line already sits on an axis with a
`# BENTOO-DIVERGENCE:` mechanism; a `::gentoo`-only file is their
patch set for their versions, which nothing here can act on.
Measured on 2026-09-06 before suppressing anything: 62 of 66
overlay-only names and 123 of 132 `::gentoo`-only names were
reachable from an ebuild. What survives suppression is the
`files/unreferenced` axis above - an overlay file NO ebuild names,
which nothing measured before this.

| Package | Axis | Names | Why it was suppressed |
|---|---|---|---|
| `app-accessibility/at-spi2-core` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `app-accessibility/brltty` | `files/gentoo-only` | 2 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `app-accessibility/espeak-ng` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: espeak-ng-cmake-gnuinstalldirs.patch |
| `app-accessibility/speech-dispatcher` | `files/overlay-only` | 2 | reached from an ebuild through ${FILESDIR}: speech-dispatcher.initd speech-dispatcher.user-initd |
| `app-admin/ansible-core` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `app-admin/calamares` | `files/gentoo-only` | 2 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `app-arch/rpm` | `files/gentoo-only` | 3 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `app-crypt/libsecret` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `app-crypt/tpm2-tools` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `app-editors/qhexedit2` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `app-emulation/libvirt` | `files/gentoo-only` | 3 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `app-emulation/open-vm-tools` | `files/overlay-only` | 3 | reached from an ebuild through ${FILESDIR}: open-vm-tools-json-c-debug-h.patch open-vm-tools-xmlsec-dl-h.patch vgauthd.initd |
| `app-emulation/qemu` | `files/overlay-only` | 2 | reached from an ebuild through ${FILESDIR}: qemu-11.1.2-fix-container-sandbox-violation.patch qemu-11.2.0-capstone-include-path.patch |
| `app-emulation/qemu` | `files/gentoo-only` | 3 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `app-emulation/qemu-guest-agent` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: qemu-11.1.2-fix-container-sandbox-violation.patch |
| `app-emulation/wine-staging` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `app-emulation/wine-vanilla` | `files/gentoo-only` | 2 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `app-forensics/aflplusplus` | `files/overlay-only` | 3 | reached from an ebuild through ${FILESDIR}: aflplusplus-5.03c-makefile-errors.patch aflplusplus-5.03c-respect-flags.patch aflplusplus-5.03c-test-instr-flags.patch |
| `app-forensics/aflplusplus` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `app-forensics/honggfuzz` | `files/overlay-only` | 2 | reached from an ebuild through ${FILESDIR}: honggfuzz-2.6-libunwind-pkgconfig.patch honggfuzz-bfd-bool.patch |
| `app-misc/tmux` | `files/overlay-only` | 2 | reached from an ebuild through ${FILESDIR}: tmux-3.7-flags.patch tmux.initd |
| `app-misc/tmux` | `files/gentoo-only` | 4 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `app-office/libreoffice` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: libreoffice-27.2-libeot-static.patch |
| `app-office/libreoffice` | `files/gentoo-only` | 13 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `app-text/calibre` | `files/overlay-only` | 2 | reached from an ebuild through ${FILESDIR}: calibre-9.13.0-jxr-test.patch calibre-9.21.0-piper.patch |
| `app-text/calibre` | `files/gentoo-only` | 4 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `app-text/cmark` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `app-text/podofo` | `files/gentoo-only` | 4 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-build/automake` | `files/gentoo-only` | 5 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-build/gn` | `files/gentoo-only` | 3 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-cpp/eigen` | `files/gentoo-only` | 7 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-cpp/glibmm` | `files/gentoo-only` | 2 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-db/mysql` | `files/overlay-only` | 3 | reached from an ebuild through ${FILESDIR}: mysql-9.7.4-cmake-build-without-client-libs-and-tools.patch mysql-9.7.4-exclude-linux-diagnostic-perfschema-error_log.patch mysql-9.7.4-openssl-4.patch |
| `dev-db/mysql` | `files/gentoo-only` | 6 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-db/sqlitebrowser` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: sqlitebrowser-no-git.patch |
| `dev-db/sqlitebrowser` | `files/gentoo-only` | 2 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-debug/rr` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: rr-zen_workaround.initd |
| `dev-debug/rr` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-games/godot` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: godot-4.8-scons-toolchain.patch |
| `dev-games/godot` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-lang/ghc` | `files/overlay-only` | 4 | reached from an ebuild through ${FILESDIR}: ghc-9.10.1-llvm-targets-riscv64-unknown-linux-musl.patch ghc-9.12.1-allow-cross-bootstrap.patch ghc-9.14.1-llvm-passes-module.patch hadrian-9.12.1-remove-with-cc-configure-flag.patch |
| `dev-lang/ghc` | `files/gentoo-only` | 25 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-lang/lua` | `files/gentoo-only` | 3 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-lang/php` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: php-8.6-musl-pathconf.patch |
| `dev-lang/php` | `files/gentoo-only` | 14 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-lang/python` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: python-3.15.3-jit-stop-tracing-reread.patch |
| `dev-libs/boost` | `files/gentoo-only` | 11 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-libs/glib` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: glib-2.90.1-mark-gdbus-server-auth-test-flaky.patch |
| `dev-libs/glib` | `files/gentoo-only` | 2 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-libs/imath` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-libs/libdnet` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-libs/libical` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-libs/libixion` | `files/gentoo-only` | 4 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-libs/libnl` | `files/gentoo-only` | 2 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-libs/liborcus` | `files/gentoo-only` | 2 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-libs/libxml2` | `files/gentoo-only` | 10 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-libs/sentry-native` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-libs/zxcvbn-c` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: zxcvbn-c-2.5-makefile-install.patch |
| `dev-python/gst-python` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: gst-python-skip-pygobject-broken-tests.patch |
| `dev-python/gst-python` | `files/gentoo-only` | 3 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-python/humanfriendly` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-qt/qtwebengine` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: qtwebengine-6.140.0-icu79-regexp-special-case.patch |
| `dev-qt/qtwebengine` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-util/android-tools` | `files/gentoo-only` | 2 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-util/breakpad` | `files/overlay-only` | 2 | reached from an ebuild through ${FILESDIR}: breakpad-2024.02.16-gcc16-vtable.patch breakpad-2026.07.24-gentoo.patch |
| `dev-util/glslang` | `files/gentoo-only` | 2 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-util/gtk-doc` | `files/gentoo-only` | 2 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-util/itstool` | `files/gentoo-only` | 2 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-util/mdds` | `files/overlay-only` | 2 | reached from an ebuild through ${FILESDIR}: mdds-3.2.1-buildsystem.patch mdds-4.0.0-buildsystem.patch |
| `dev-util/mdds` | `files/gentoo-only` | 4 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-util/nvidia-cuda-toolkit` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-util/vulkan-tools` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-vcs/git` | `files/gentoo-only` | 8 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `dev-vcs/pre-commit` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `gnome-base/gdm` | `files/gentoo-only` | 8 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `gnome-base/gnome-control-center` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: gnome-control-center-51.2.1-gentoo-optional-features.patch |
| `gnome-base/gnome-session` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: gnome-session-51.0-Make-systemd-optional.patch |
| `gnome-base/gnome-session` | `files/gentoo-only` | 6 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `gnome-base/gnome-session-openrc` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `gnome-base/gnome-settings-daemon` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `gnome-base/gnome-shell` | `files/gentoo-only` | 2 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `gnome-base/librsvg` | `files/gentoo-only` | 3 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `gnome-base/nautilus` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: 51.0-optional-gstreamer.patch |
| `gnome-base/nautilus` | `files/gentoo-only` | 2 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `gnome-extra/gnome-calculator` | `files/gentoo-only` | 2 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `gnome-extra/gnome-contacts` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `gnome-extra/gnome-software` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `gnome-extra/gnome-weather` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: gnome-weather-50.0-typescript7.patch |
| `kde-plasma/powerdevil` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: powerdevil-ddc-redetect-invalid-displays.patch |
| `mail-mta/proton-mail-bridge` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: proton-mail-bridge.initd |
| `media-gfx/blender` | `files/overlay-only` | 3 | reached from an ebuild through ${FILESDIR}: blender-5.1.0-eigen-3.4-jacobiSvd.patch blender-5.2.3-openvdb-14.patch blender-5.3.1-manifold-4.patch |
| `media-gfx/blender` | `files/gentoo-only` | 6 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `media-gfx/digikam` | `files/overlay-only` | 2 | reached from an ebuild through ${FILESDIR}: digikam-9.2.0-cmake.patch digikam-9.2.0-opencv5.patch |
| `media-gfx/digikam` | `files/gentoo-only` | 2 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `media-gfx/fontforge` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: fontforge-20251009-harfbuzz-optional.patch |
| `media-gfx/fontforge` | `files/gentoo-only` | 3 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `media-gfx/freecad` | `files/gentoo-only` | 19 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `media-gfx/openvdb` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: openvdb-14.0.0-cmake_fixes.patch |
| `media-gfx/openvdb` | `files/gentoo-only` | 4 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `media-gfx/sane-backends` | `files/gentoo-only` | 2 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `media-libs/fontconfig` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `media-libs/glycin` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `media-libs/gst-plugins-bad` | `files/gentoo-only` | 5 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `media-libs/gst-plugins-base` | `files/gentoo-only` | 3 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `media-libs/gst-plugins-good` | `files/gentoo-only` | 4 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `media-libs/gstreamer` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: gstreamer-1.24.10-disable-test-with-no-tools.patch |
| `media-libs/gstreamer-editing-services` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `media-libs/libepoxy` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `media-libs/libffado` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `media-libs/mesa` | `files/overlay-only` | 3 | reached from an ebuild through ${FILESDIR}: mesa-anv-bvh-batch-args-align8.patch mesa-astc-spirv1.2.patch mesa-python-close-generated-files.patch |
| `media-libs/mesa` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `media-libs/oidn` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: oidn-2.5.1-amdgpu-targets.patch |
| `media-libs/oidn` | `files/gentoo-only` | 5 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `media-libs/opencolorio` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: opencolorio-2.6.0-adjust-python-installation.patch |
| `media-libs/opencolorio` | `files/gentoo-only` | 2 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `media-libs/opencv` | `files/overlay-only` | 3 | reached from an ebuild through ${FILESDIR}: opencv-4.13.0-use-system-flatbuffers.patch opencv-5.0.0-use-system-opencl.patch opencv_contrib-5.0.0-cuda-13.0.patch |
| `media-libs/opencv` | `files/gentoo-only` | 19 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `media-libs/openimageio` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: openimageio-3.2.2.0-heif-find-fix.patch |
| `media-libs/openimageio` | `files/gentoo-only` | 6 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `media-libs/opensubdiv` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: opensubdiv-3.8.0-use-gnuinstalldirs.patch |
| `media-libs/opensubdiv` | `files/gentoo-only` | 3 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `media-libs/shaderc` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `media-libs/vulkan-layers` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: vulkan-layers-descriptor-hashing-32bit-align.patch |
| `media-plugins/frei0r-plugins` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `media-plugins/gst-plugins-libav` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `media-plugins/gst-plugins-opencv` | `files/overlay-only` | 2 | reached from an ebuild through ${FILESDIR}: gst-plugins-bad-1.28.6-use-system-libs-opencv.patch gst-plugins-bad-1.29.2-use-system-libs-opencv.patch |
| `media-video/vlc` | `files/gentoo-only` | 8 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `net-analyzer/netdata` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: netdata-2.13.0-system-libs.patch |
| `net-analyzer/wireshark` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `net-im/telegram-desktop` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `net-libs/grpc` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: grpc-1.86.0-openssl4-const-x509-name.patch |
| `net-libs/grpc` | `files/gentoo-only` | 6 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `net-libs/libqmi` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `net-libs/libsoup` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `net-libs/mbedtls` | `files/overlay-only` | 3 | reached from an ebuild through ${FILESDIR}: mbedtls-3.6.7-allow-install-headers-to-different-location.patch mbedtls-3.6.8-add-version-suffix-for-all-installable-targets.patch mbedtls-3.6.8-slotted-version.patch |
| `net-libs/mbedtls` | `files/gentoo-only` | 6 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `net-libs/nodejs` | `files/overlay-only` | 7 | reached from an ebuild through ${FILESDIR}: nodejs-24.14.0-32-bit.patch nodejs-24.18.1-paxmarking.patch nodejs-26.11.0-add-missing-functional-inc.patch nodejs-26.11.0-format-cstdlib.patch nodejs-26.11.0-paxmarking.patch nodejs-test-mkdir-recursive-eacces.patch nodejs-v8-icu79-regexp-special-case.patch |
| `net-libs/nodejs` | `files/gentoo-only` | 14 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `net-libs/webkit-gtk` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: 2.52.5-EventTarget-gcc16.patch |
| `net-libs/webkit-gtk` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `net-misc/modemmanager` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `net-misc/remmina` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: remmina-1.4.44-kde-output-order-generated-dir.patch |
| `net-misc/remmina` | `files/gentoo-only` | 3 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `net-misc/spice-gtk` | `files/gentoo-only` | 2 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `sci-biology/foldingathome` | `files/overlay-only` | 4 | reached from an ebuild through ${FILESDIR}: 10-fah-client.rules fah-client.service foldingathome-confd foldingathome-initd |
| `sci-biology/foldingathome` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `sci-libs/dlib` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `sci-libs/vtk` | `files/gentoo-only` | 4 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `sci-ml/onnx` | `files/gentoo-only` | 4 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `sys-apps/coreutils` | `files/gentoo-only` | 6 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `sys-apps/dbus` | `files/gentoo-only` | 4 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `sys-apps/dtc` | `files/gentoo-only` | 2 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `sys-apps/fakeroot` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: fakeroot-2.1.4-musl.patch |
| `sys-apps/fakeroot` | `files/gentoo-only` | 2 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `sys-apps/file` | `files/gentoo-only` | 8 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `sys-apps/firejail` | `files/gentoo-only` | 5 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `sys-apps/flatpak` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: flatpak-test-runtime-locale-nonfatal.patch |
| `sys-apps/flatpak` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `sys-apps/osinfo-db-tools` | `files/gentoo-only` | 3 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `sys-apps/systemd` | `files/gentoo-only` | 2 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `sys-apps/util-linux` | `files/gentoo-only` | 4 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `sys-apps/xdg-desktop-portal` | `files/overlay-only` | 2 | reached from an ebuild through ${FILESDIR}: xdg-desktop-portal-fix-dbus-service-startup.patch xdg-desktop-portal-skip-sandbox-hostile-tests.patch |
| `sys-apps/xdg-desktop-portal` | `files/gentoo-only` | 3 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `sys-devel/distcc` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `sys-libs/glibc` | `files/gentoo-only` | 7 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `sys-libs/libcap-ng` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `sys-libs/libunwind` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: libunwind-1.8.3-xcclinker.patch |
| `sys-libs/libunwind` | `files/gentoo-only` | 3 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `www-client/epiphany` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: epiphany-51.1-disable-web-view-test.patch |
| `www-client/epiphany` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `x11-misc/shared-mime-info` | `files/gentoo-only` | 1 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |
| `x11-wm/mutter` | `files/overlay-only` | 1 | reached from an ebuild through ${FILESDIR}: mutter-51.0-meta-wayland-touch.patch |
| `x11-wm/mutter` | `files/gentoo-only` | 3 | ::gentoo's own patch set for its own versions; the PATCHES axis is where a missing fix would show |

## Stale `md5-cache` entries

An `_eclasses_` hash differs for an eclass the overlay does not
ship. Both trees resolved the same file, so the two hashes cannot
describe different content - only different moments. The overlay
cache is out of date; the tree is not divergent (story 008, R2).

These are **not** counted among the divergence rows above and do
not affect the exit code.

| Package | `PV` | Eclass | Observation |
|---|---|---|---|
| `app-accessibility/at-spi2-core` | `2.62.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `app-accessibility/orca` | `51.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `app-admin/ansible` | `15.1.0-r1` | `distutils-r1` | overlay md5-cache records 3509e65b6b67, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `app-admin/ansible-core` | `2.22.1` | `distutils-r1` | overlay md5-cache records 3509e65b6b67, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `app-admin/calamares` | `3.4.3` | `ecm` | overlay md5-cache records 03a053449c50, ::gentoo's d6652f4cf379, for an eclass the overlay does not ship |
| `app-admin/calamares` | `3.4.3` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `app-admin/system-config-printer` | `1.5.18-r3` | `distutils-r1` | overlay md5-cache records b6c87bbd4ee3, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `app-admin/system-config-printer` | `1.5.18-r3` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `app-containers/podman` | `6.2.1` | `go-env` | overlay md5-cache records fca4e820393c, ::gentoo's 45700f9aca0a, for an eclass the overlay does not ship |
| `app-containers/podman` | `6.2.1` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `app-containers/podman-compose` | `1.6.0` | `distutils-r1` | overlay md5-cache records b6c87bbd4ee3, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `app-containers/podman-compose` | `1.6.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `app-crypt/swtpm` | `0.10.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `app-crypt/tpm2-tools` | `5.8` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `app-editors/gnome-text-editor` | `51.0` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `app-editors/gnome-text-editor` | `51.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `app-editors/qhexedit2` | `0.9.0-r1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `app-editors/vim` | `9.2.1514` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `app-emulation/crossover-bin` | `26.3.0-r1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `app-emulation/crossover-bin` | `26.3.0-r1` | `unpacker` | overlay md5-cache records a89c769f7dcf, ::gentoo's 4332a3f8fa97, for an eclass the overlay does not ship |
| `app-emulation/libvirt` | `12.10.0` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `app-emulation/libvirt` | `12.10.0` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `app-emulation/qemu` | `11.2.0` | `distutils-r1` | overlay md5-cache records 3509e65b6b67, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `app-emulation/virtiofsd` | `1.15.0` | `cargo` | overlay md5-cache records f37054abdadc, ::gentoo's f8a47e4ca9fb, for an eclass the overlay does not ship |
| `app-eselect/eselect-repository` | `15` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `app-forensics/aflplusplus` | `5.03c` | `llvm-r2` | overlay md5-cache records e661c568264e, ::gentoo's 9f39e8a89f8a, for an eclass the overlay does not ship |
| `app-forensics/aflplusplus` | `5.03c` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `app-misc/trash-cli` | `0.26.9.29` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `app-misc/trash-cli` | `0.26.9.29` | `distutils-r1` | overlay md5-cache records b6c87bbd4ee3, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `app-portage/mirrorselect` | `2.8.1` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `app-portage/mirrorselect` | `2.8.1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `app-text/cmark` | `0.31.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `app-text/iso-codes` | `4.20.1` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `app-text/iso-codes` | `4.20.1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `app-text/papers` | `51.1` | `cargo` | overlay md5-cache records f37054abdadc, ::gentoo's f8a47e4ca9fb, for an eclass the overlay does not ship |
| `app-text/papers` | `51.1` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `app-text/papers` | `51.1` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-build/automake` | `1.19` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-build/gn` | `0.2603` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-build/gn` | `0.2616` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-build/meson-format-array` | `0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-build/ninja` | `1.13.2-r1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-cpp/abseil-cpp` | `20260817.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-cpp/atkmm` | `2.28.5` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-cpp/atkmm` | `2.28.5` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `dev-cpp/cairomm` | `1.14.6` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-cpp/cairomm` | `1.14.6` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `dev-cpp/eigen` | `3.4.1-r1` | `llvm-r2` | overlay md5-cache records e661c568264e, ::gentoo's 9f39e8a89f8a, for an eclass the overlay does not ship |
| `dev-cpp/eigen` | `3.4.1-r1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-cpp/glibmm` | `2.66.10` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `dev-cpp/glibmm` | `2.66.10` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-cpp/glibmm` | `2.90.0` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `dev-cpp/glibmm` | `2.90.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-cpp/gtkmm` | `3.24.11` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-cpp/gtkmm` | `3.24.11` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `dev-cpp/gtkmm` | `4.24.0` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `dev-cpp/gtkmm` | `4.24.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-cpp/mm-common` | `1.0.8` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `dev-cpp/mm-common` | `1.0.8` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-cpp/pangomm` | `2.46.5` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `dev-cpp/pangomm` | `2.46.5` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-debug/rr` | `5.10.0` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-java/java-config` | `2.3.4` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-java/java-config` | `2.3.4` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `dev-lang/ghc` | `9.14.1` | `llvm-r2` | overlay md5-cache records e661c568264e, ::gentoo's 9f39e8a89f8a, for an eclass the overlay does not ship |
| `dev-lang/ghc` | `9.14.1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-lang/ghc` | `9.14.1` | `unpacker` | overlay md5-cache records a89c769f7dcf, ::gentoo's 4332a3f8fa97, for an eclass the overlay does not ship |
| `dev-libs/boost` | `1.92.0-r1` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-libs/boost` | `1.93.0` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-libs/gjs` | `1.90.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-libs/gobject-introspection` | `1.86.0-r1` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `dev-libs/gobject-introspection` | `1.86.0-r1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-libs/icu` | `79.1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-libs/imath` | `3.2.3` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-libs/jsoncpp` | `1.9.8` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-libs/jsoncpp` | `1.9.8` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `dev-libs/libbytesize` | `2.12` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-libs/libcbor` | `0.15.1` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-libs/libdnet` | `1.18.3` | `distutils-r1` | overlay md5-cache records b6c87bbd4ee3, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `dev-libs/libdnet` | `1.18.3` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-libs/libglib-testing` | `0.2.0` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `dev-libs/libglib-testing` | `0.2.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-libs/libical` | `3.0.20-r2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-libs/libixion` | `0.20.0-r1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-libs/libixion` | `0.21.0` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-libs/libnl` | `3.12.0` | `distutils-r1` | overlay md5-cache records b6c87bbd4ee3, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `dev-libs/libnl` | `3.12.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-libs/liborcus` | `0.21.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-libs/libwacom` | `2.20.1` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `dev-libs/libwacom` | `2.20.1` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-libs/libxml2` | `2.15.4` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `dev-libs/libxml2` | `2.15.4` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-libs/libxslt` | `1.1.45-r1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-libs/mathjax` | `3.2.2-r2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-libs/newt` | `0.52.25-r2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-libs/sord` | `0.16.22` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-libs/sord` | `0.16.22` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `dev-python/coloredlogs` | `15.0.1-r2` | `distutils-r1` | overlay md5-cache records b6c87bbd4ee3, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `dev-python/coloredlogs` | `15.0.1-r2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-python/humanfriendly` | `10.1` | `distutils-r1` | overlay md5-cache records b6c87bbd4ee3, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `dev-python/humanfriendly` | `10.1` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-python/lit` | `23.1.8` | `distutils-r1` | overlay md5-cache records 3509e65b6b67, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `dev-python/pefile` | `2024.8.26` | `distutils-r1` | overlay md5-cache records 3509e65b6b67, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `dev-python/pivy` | `0.6.11` | `distutils-r1` | overlay md5-cache records b6c87bbd4ee3, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `dev-python/pivy` | `0.6.11` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-python/pyatspi` | `2.58.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `dev-python/pyatspi` | `2.58.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-python/pycups` | `2.0.4` | `distutils-r1` | overlay md5-cache records b6c87bbd4ee3, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `dev-python/pycups` | `2.0.4` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-python/pycxx` | `7.2.1` | `distutils-r1` | overlay md5-cache records b6c87bbd4ee3, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `dev-python/pycxx` | `7.2.1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-python/pydecomp` | `0.3-r3` | `distutils-r1` | overlay md5-cache records b6c87bbd4ee3, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `dev-python/pydecomp` | `0.3-r3` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-python/pyopengl` | `3.1.10` | `distutils-r1` | overlay md5-cache records 3509e65b6b67, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `dev-python/pyopengl` | `4.0.0` | `distutils-r1` | overlay md5-cache records 3509e65b6b67, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `dev-python/pyside` | `6.12.1` | `distutils-r1` | overlay md5-cache records b6c87bbd4ee3, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `dev-python/pyside` | `6.12.1` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-python/qemu-qmp` | `0.0.6-r1` | `distutils-r1` | overlay md5-cache records 3509e65b6b67, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `dev-python/ruamel-yaml-clib` | `0.2.15` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-python/ruamel-yaml-clib` | `0.2.15` | `distutils-r1` | overlay md5-cache records b6c87bbd4ee3, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `dev-python/seaborn` | `0.13.2` | `distutils-r1` | overlay md5-cache records 3509e65b6b67, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `dev-util/act` | `0.2.99` | `go-env` | overlay md5-cache records fca4e820393c, ::gentoo's 45700f9aca0a, for an eclass the overlay does not ship |
| `dev-util/android-tools` | `36.0.1` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-util/catalyst` | `4.2.0` | `distutils-r1` | overlay md5-cache records b6c87bbd4ee3, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `dev-util/catalyst` | `4.2.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-util/esbuild` | `0.28.2` | `go-env` | overlay md5-cache records fca4e820393c, ::gentoo's 45700f9aca0a, for an eclass the overlay does not ship |
| `dev-util/gdbus-codegen` | `2.90.2` | `distutils-r1` | overlay md5-cache records 3509e65b6b67, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `dev-util/gdbus-codegen` | `2.90.3` | `distutils-r1` | overlay md5-cache records 3509e65b6b67, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `dev-util/gi-docgen` | `2026.1` | `distutils-r1` | overlay md5-cache records b6c87bbd4ee3, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `dev-util/gi-docgen` | `2026.1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-util/gtk-doc` | `1.37.1` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-util/gtk-doc` | `1.37.1` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `dev-util/itstool` | `2.0.7_p20250326` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-util/meld` | `3.24.1` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `dev-util/meld` | `3.24.1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-util/patchutils` | `0.4.5-r1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-util/sysprof` | `51.0` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `dev-util/sysprof` | `51.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-util/sysprof-capture` | `51.0` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `dev-util/sysprof-capture` | `51.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-vcs/git` | `2.56.1` | `cargo` | overlay md5-cache records f37054abdadc, ::gentoo's f8a47e4ca9fb, for an eclass the overlay does not ship |
| `dev-vcs/git` | `2.56.1` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `dev-vcs/git` | `2.56.1` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `dev-vcs/pre-commit` | `4.7.0` | `distutils-r1` | overlay md5-cache records b6c87bbd4ee3, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `dev-vcs/pre-commit` | `4.7.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `gnome-base/gdm` | `51.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `gnome-base/gnome-control-center` | `51.2.1` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `gnome-base/gnome-desktop` | `51.0-r300` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `gnome-base/gnome-desktop` | `51.0-r300` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `gnome-base/gnome-desktop` | `51.0-r400` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `gnome-base/gnome-desktop` | `51.0-r400` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `gnome-base/gnome-session` | `51.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `gnome-base/gnome-session` | `51.0` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `gnome-base/gnome-session-openrc` | `51.0_p20260809` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `gnome-base/gnome-session-openrc` | `51.0_p20260809` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `gnome-base/gnome-settings-daemon` | `51.1` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `gnome-base/gnome-shell` | `51.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `gnome-base/gsettings-desktop-schemas` | `51.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `gnome-base/gsettings-desktop-schemas` | `51.0` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `gnome-base/gvfs` | `1.62.0` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `gnome-base/gvfs` | `1.62.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `gnome-base/nautilus` | `51.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `gnome-extra/gnome-calculator` | `51.1` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `gnome-extra/gnome-calculator` | `51.1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `gnome-extra/gnome-calendar` | `51.0` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `gnome-extra/gnome-calendar` | `51.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `gnome-extra/gnome-characters` | `51.0` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `gnome-extra/gnome-characters` | `51.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `gnome-extra/gnome-clocks` | `51.0` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `gnome-extra/gnome-clocks` | `51.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `gnome-extra/gnome-contacts` | `51.0` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `gnome-extra/gnome-contacts` | `51.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `gnome-extra/gnome-software` | `51.1` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `gnome-extra/gnome-software` | `51.1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `gnome-extra/gnome-system-monitor` | `51.1` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `gnome-extra/gnome-system-monitor` | `51.1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `gnome-extra/gnome-weather` | `50.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `gnome-extra/gnome-weather` | `50.0` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `gnome-extra/sushi` | `51.2` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `gnome-extra/sushi` | `51.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `gnome-extra/tecla` | `51.0` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `gnome-extra/tecla` | `51.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `gui-apps/gnome-console` | `51.0` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `gui-apps/gnome-console` | `51.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `gui-libs/gtksourceview` | `5.22.0` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `gui-libs/gtksourceview` | `5.22.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `gui-libs/libadwaita` | `1.10.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `gui-libs/libadwaita` | `1.10.0` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `gui-libs/vte` | `0.84.3` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `gui-libs/vte-common` | `0.84.3` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `gui-libs/vte-common` | `0.84.3` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `llvm-core/clang` | `22.1.8` | `llvm.org` | overlay md5-cache records aaeee49335fc, ::gentoo's 427080d02cca, for an eclass the overlay does not ship |
| `llvm-core/clang` | `22.1.8` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `llvm-core/lld` | `22.1.8-r1` | `llvm.org` | overlay md5-cache records aaeee49335fc, ::gentoo's 427080d02cca, for an eclass the overlay does not ship |
| `llvm-core/lld` | `22.1.8-r1` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `llvm-runtimes/compiler-rt` | `22.1.8` | `llvm.org` | overlay md5-cache records aaeee49335fc, ::gentoo's 427080d02cca, for an eclass the overlay does not ship |
| `llvm-runtimes/compiler-rt` | `22.1.8` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `mail-mta/proton-mail-bridge` | `3.27.2` | `go-env` | overlay md5-cache records fca4e820393c, ::gentoo's 45700f9aca0a, for an eclass the overlay does not ship |
| `media-fonts/adwaita-fonts` | `51.0` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-fonts/adwaita-fonts` | `51.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-gfx/exiv2` | `0.28.9` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-gfx/fontforge` | `20251009` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-gfx/freecad` | `26.3` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-gfx/inkscape` | `1.4.4-r1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-gfx/inkscape` | `1.5_alpha` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-gfx/loupe` | `51.2` | `cargo` | overlay md5-cache records f37054abdadc, ::gentoo's f8a47e4ca9fb, for an eclass the overlay does not ship |
| `media-gfx/loupe` | `51.2` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-gfx/loupe` | `51.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-gfx/openvdb` | `14.0.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-gfx/sane-backends` | `1.4.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-libs/gexiv2` | `0.14.7-r2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-libs/gexiv2` | `0.14.7-r2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-libs/glycin` | `2.2.6` | `cargo` | overlay md5-cache records f37054abdadc, ::gentoo's f8a47e4ca9fb, for an eclass the overlay does not ship |
| `media-libs/glycin` | `2.2.6` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-libs/glycin` | `2.2.6` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-libs/gst-plugins-base` | `1.28.10` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-libs/gst-plugins-base` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-libs/gst-plugins-good` | `1.28.10` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-libs/gst-plugins-good` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-libs/gst-plugins-ugly` | `1.28.10` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-libs/gst-plugins-ugly` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-libs/gstreamer` | `1.28.10` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-libs/gstreamer` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-libs/harfbuzz` | `15.2.0` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-libs/harfbuzz` | `15.2.0` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-libs/jbig2dec` | `0.20` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-libs/libcamera` | `0.8.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-libs/libcamera` | `0.8.0` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-libs/libffado` | `2.5.0_p5` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-libs/libmypaint` | `1.6.1-r3` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-libs/libsndfile` | `1.2.2-r2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-libs/lilv` | `0.28.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-libs/lilv` | `0.28.0` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-libs/lv2` | `1.18.10-r2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-libs/lv2` | `1.18.10-r2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-libs/oidn` | `2.5.1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-libs/opencolorio` | `2.6.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-libs/openimageio` | `3.2.3.0` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-libs/opensubdiv` | `3.8.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-libs/shaderc` | `2026.5` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-libs/sratom` | `0.6.22` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-libs/sratom` | `0.6.22` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-a52dec` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-a52dec` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-adaptivedemux2` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-amr` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-amr` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-aom` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-assrender` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-bluez` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-bs2b` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-bs2b` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-cairo` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-cdio` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-cdio` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-cdparanoia` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-cdparanoia` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-chromaprint` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-chromaprint` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-colormanagement` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-dash` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-dtls` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-dts` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-dts` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-dv` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-dv` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-dvb` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-dvdread` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-dvdread` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-faac` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-faac` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-faad` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-faad` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-flac` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-gtk` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-hls` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-jack` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-jpeg` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-ladspa` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-ladspa` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-lame` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-ldac` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-libav` | `1.28.10` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-libav` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-libpng` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-libvisual` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-libvisual` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-lv2` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-modplug` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-mpeg2enc` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-mpeg2enc` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-mpg123` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-mplex` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-mplex` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-neon` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-neon` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-openaptx` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-openh264` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-opus` | `1.28.10` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-opus` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-oss` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-pulse` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-raw1394` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-raw1394` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-resindvd` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-resindvd` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-rtmp` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-rtmp` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-sbc` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-sctp` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-shout2` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-shout2` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-sidplay` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-sidplay` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-smoothstreaming` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-soundtouch` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-soup` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-speex` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-srt` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-srtp` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-taglib` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-twolame` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-twolame` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-uvch264` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-v4l2` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-voaacenc` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-voaacenc` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-voamrwbenc` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-voamrwbenc` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-vpx` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-wavpack` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-wavpack` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-webp` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-webrtc` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-webrtc` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-x264` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-x265` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-ximagesrc` | `1.29.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-zbar` | `1.29.2` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-plugins/gst-plugins-zbar` | `1.29.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `media-sound/liblc3` | `1.1.3` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `media-sound/liblc3` | `1.1.3` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `net-analyzer/net-snmp` | `5.9.5.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `net-firewall/ufw` | `0.36.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `net-libs/glib-networking` | `2.90.1` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `net-libs/glib-networking` | `2.90.1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `net-libs/gtk-vnc` | `1.6.1` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `net-libs/gtk-vnc` | `1.6.1` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `net-libs/gupnp` | `1.6.10` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `net-libs/gupnp` | `1.6.10` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `net-libs/libmbim` | `1.34.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `net-libs/libmbim` | `1.34.0` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `net-libs/libpsl` | `0.23.3` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `net-libs/libpsl` | `0.23.3` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `net-libs/libqmi` | `1.39.1_pre20261114` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `net-libs/libqmi` | `1.39.1_pre20261114` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `net-libs/libsoup` | `3.8.1` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `net-libs/libsoup` | `3.8.1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `net-libs/libtorrent-rasterbar` | `2.1.3` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `net-libs/mbedtls` | `3.6.8` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `net-misc/gnome-connections` | `51.0` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `net-misc/gnome-connections` | `51.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `net-misc/modemmanager` | `1.25.95_p20261117` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `net-misc/modemmanager` | `1.25.95_p20261117` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `net-misc/remmina` | `1.4.44` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `net-misc/spice-gtk` | `0.43` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `net-misc/spice-gtk` | `0.43` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `net-misc/wget` | `1.25.0-r3` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `net-misc/wget` | `1.25.0-r3` | `unpacker` | overlay md5-cache records a89c769f7dcf, ::gentoo's 4332a3f8fa97, for an eclass the overlay does not ship |
| `net-print/hplip` | `3.26.6-r1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `net-wireless/bluez` | `5.88` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `sci-libs/blas-lapack-aux-wrapper` | `6-r1` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `sci-libs/blas-lapack-aux-wrapper` | `6-r1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `sci-libs/dlib` | `20.1` | `distutils-r1` | overlay md5-cache records b6c87bbd4ee3, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `sci-libs/dlib` | `20.1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `sci-libs/lapack` | `3.12.1-r2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `sci-libs/vtk` | `9.7.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `sci-mathematics/manifold` | `4.0.0` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `sys-apps/coreutils` | `9.12` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `sys-apps/file` | `5.48` | `distutils-r1` | overlay md5-cache records b6c87bbd4ee3, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `sys-apps/file` | `5.48` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `sys-apps/firejail` | `0.9.82.2` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `sys-apps/fwupd` | `2.1.10` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `sys-apps/fwupd` | `2.1.10` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `sys-apps/fwupd-efi` | `1.9` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `sys-apps/fwupd-efi` | `1.9` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `sys-apps/fwupd-efi` | `1.9` | `secureboot` | overlay md5-cache records 253de61d5389, ::gentoo's 7fb9665e3b5b, for an eclass the overlay does not ship |
| `sys-apps/i2c-tools` | `4.4` | `distutils-r1` | overlay md5-cache records b6c87bbd4ee3, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `sys-apps/i2c-tools` | `4.4` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `sys-apps/osinfo-db-tools` | `1.12.0-r1` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `sys-apps/osinfo-db-tools` | `1.12.0-r1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `sys-apps/tuned` | `2.29.0` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `sys-apps/usbutils` | `020` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `sys-apps/usbutils` | `020` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `sys-apps/uswid` | `0.6.0` | `distutils-r1` | overlay md5-cache records b6c87bbd4ee3, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `sys-apps/uswid` | `0.6.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `sys-apps/uutils-coreutils` | `0.13.0` | `cargo` | overlay md5-cache records f37054abdadc, ::gentoo's f8a47e4ca9fb, for an eclass the overlay does not ship |
| `sys-auth/pambase` | `20260730` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `sys-block/fio` | `3.43` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `sys-cluster/minikube` | `1.38.1-r1` | `go-env` | overlay md5-cache records fca4e820393c, ::gentoo's 45700f9aca0a, for an eclass the overlay does not ship |
| `sys-devel/distcc` | `3.4-r9` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `sys-fs/zfs` | `2.4.5` | `distutils-r1` | overlay md5-cache records b6c87bbd4ee3, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `sys-fs/zfs` | `2.4.5` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `sys-libs/libblockdev` | `3.6.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `sys-libs/pam_wrapper` | `1.1.8` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `sys-power/switcheroo-control` | `3.0` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `sys-power/switcheroo-control` | `3.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `sys-process/iotop` | `0.6_p20230124` | `distutils-r1` | overlay md5-cache records b6c87bbd4ee3, ::gentoo's 6677d7d05e23, for an eclass the overlay does not ship |
| `sys-process/iotop` | `0.6_p20230124` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `www-client/epiphany` | `51.3` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `x11-base/xcb-proto` | `1.17.0` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `x11-drivers/xf86-video-qxl` | `0.1.6-r1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `x11-libs/vte` | `0.84.3` | `meson` | overlay md5-cache records 8f31ee3f713c, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `x11-libs/vte` | `0.84.3` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `x11-misc/libinput-gestures` | `2.81` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `x11-themes/adwaita-icon-theme` | `51.0-r1` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `x11-themes/adwaita-icon-theme` | `51.0-r1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `x11-themes/gnome-backgrounds` | `51.0.1` | `meson` | overlay md5-cache records 4d3a148e5931, ::gentoo's f990f5a3b7a6, for an eclass the overlay does not ship |
| `x11-themes/gnome-backgrounds` | `51.0.1` | `python-utils-r1` | overlay md5-cache records 025367880f07, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |
| `x11-wm/mutter` | `51.2` | `python-utils-r1` | overlay md5-cache records e45154171a34, ::gentoo's cbe123a11188, for an eclass the overlay does not ship |

Remediation: `egencache --update --repo bentoo`

## Distfiles with no digest

A file named in `SRC_URI` with no `DIST` line in the package
`Manifest`. Portage stops at "Insufficient data for checksum
verification", so the ebuild cannot be merged at all -- and if
`::gentoo` ships the same version, the overlay shadows a working
copy with a broken one.

Unlike everything above, this axis does **not** compare the two
trees, so overlay-only packages are in scope too. It **does** fail
the run.

- none

## `${FILESDIR}` references matching no file

A path an ebuild reads through `${FILESDIR}` that no file under
the package `files/` matches. Under EAPI 8 the install helpers die
on it, so the package cannot install. A path the ebuild first
tests with `-d`/`-e`/`-f`/`-s` is optional and is not listed.

- none

## Files no ebuild names

A file under a package `files/` directory that no ebuild of
that package reaches through `${FILESDIR}`. Usually a patch
left behind by a bump: the ebuild that applied it is gone and
the file stayed.

Overlay-wide, like the digest check above -- an orphan is litter
in this tree, not a difference from `::gentoo`, so restricting it
to shared packages would have skipped the ones nobody reviews. It
does **not** fail the run: it misleads a reader and breaks
nothing, the same call the stale-tag section makes.

| Package | Count | Names |
|---|---|---|
| `app-emulation/qemu` | 1 | `qemu-9.2.0-capstone-include-path.patch` |
| `app-office/libreoffice-l10n` | 1 | `lo_gen_langs.sh` |
| `app-text/calibre` | 1 | `calibre-9.18.0-piper.patch` |
| `dev-libs/gbinder` | 1 | `gbinder-1.1.52-respect-env.patch` |
| `dev-util/breakpad` | 2 | `breakpad-2023.06.01-gentoo.patch breakpad-2023.06.01-reinterpret.patch` |
| `media-libs/libopenshot` | 1 | `libopenshot-opencv5-cxx20.patch` |
| `media-plugins/frei0r-plugins` | 1 | `frei0r-plugins-opencv5-xobjdetect.patch` |
| `net-libs/mbedtls` | 2 | `mbedtls-3.6.7-add-version-suffix-for-all-installable-targets.patch mbedtls-3.6.7-slotted-version.patch` |
| `net-libs/nodejs` | 1 | `nodejs-merve-shared-simdutf.patch` |
| `net-libs/webkit-gtk` | 1 | `2.54.3-fix-gtk-builds.patch` |
| `sci-libs/vtk` | 1 | `vtk-9.6.2-ioss-libfmt-12.patch` |
| `sys-firmware/edk2` | 1 | `edk2-202608-fix-gic-hvf.patch` |
| `sys-firmware/seabios` | 1 | `seabios/config.seabios-128k` |
| `www-client/chromium` | 8 | `chromium-152-unbundle-minizip-undo-unicode.patch chromium-154-revert-signed-web-bundles-crubit.patch chromium-155-athm-cxx-bridge.patch chromium-155-cbor-crubit-optional.patch chromium-157-bindgen-libclang-paths.patch chromium-157-revert-qr-code-crubit-only.patch chromium-158-blink-fonts-cxx-not-crubit.patch chromium-158-revert-web-bundle-parser-crubit.patch` |
| `www-client/librewolf` | 2 | `disable-auto-update.policy.json librewolf-py315-manifestparser.patch` |
| `www-client/librewolf-bin` | 2 | `disable-auto-update.policy.json gentoo-default-prefs.js` |

Remediation: delete them, or restore the ebuild that used
them. Check `git log` before deleting -- a file can be
orphaned by a bump that is about to be reverted.

## Divergence tags whose reason evaporated

A `# BENTOO-DIVERGENCE:` tag naming an axis on which the two
trees no longer differ. `::gentoo` caught up; the tag now
documents a difference that is not there.

This overlay sends nothing upstream, so a divergence never drains
on its own -- noticing that it became unnecessary is the only way
the maintenance debt ever shrinks. These rows do **not** fail the
run.

| Ebuild | Axis | Observation |
|---|---|---|
| `dev-python/pyopengl-4.0.0` | `IUSE` | tag names this axis but the two trees no longer differ on it - ::gentoo caught up; drop the tag and whatever it justified |
| `dev-python/pyopengl-4.0.0` | `REQUIRED_USE` | tag names this axis but the two trees no longer differ on it - ::gentoo caught up; drop the tag and whatever it justified |
| `dev-python/pyopengl-4.0.0` | `DEPEND` | tag names this axis but the two trees no longer differ on it - ::gentoo caught up; drop the tag and whatever it justified |
| `dev-python/gst-python-1.28.10` | `REQUIRED_USE` | tag names this axis but the two trees no longer differ on it - ::gentoo caught up; drop the tag and whatever it justified |
| `dev-lang/python-3.15.3` | `IUSE_DEFAULTS` | tag names this axis but the two trees no longer differ on it - ::gentoo caught up; drop the tag and whatever it justified |
| `dev-python/pyopengl-4.0.0` | `BDEPEND` | tag names this axis but the two trees no longer differ on it - ::gentoo caught up; drop the tag and whatever it justified |
| `dev-python/gst-python-1.28.10` | `IUSE` | tag names this axis but the two trees no longer differ on it - ::gentoo caught up; drop the tag and whatever it justified |
| `media-libs/gstreamer-editing-services-1.28.10` | `PATCHES` | tag names this axis but the two trees no longer differ on it - ::gentoo caught up; drop the tag and whatever it justified |
| `media-libs/gst-plugins-bad-1.28.10` | `PATCHES` | tag names this axis but the two trees no longer differ on it - ::gentoo caught up; drop the tag and whatever it justified |
| `net-libs/libtorrent-rasterbar-2.1.3` | `PATCHES` | tag names this axis but the two trees no longer differ on it - ::gentoo caught up; drop the tag and whatever it justified |
| `app-emulation/virtiofsd-1.15.0` | `DEPEND` | tag names this axis but the two trees no longer differ on it - ::gentoo caught up; drop the tag and whatever it justified |
| `media-plugins/gst-plugins-libav-1.28.10` | `PATCHES` | tag names this axis but the two trees no longer differ on it - ::gentoo caught up; drop the tag and whatever it justified |
| `dev-util/android-tools-36.0.1` | `DEPEND` | tag names this axis but the two trees no longer differ on it - ::gentoo caught up; drop the tag and whatever it justified |
| `dev-python/pyopengl-4.0.0` | `RDEPEND` | tag names this axis but the two trees no longer differ on it - ::gentoo caught up; drop the tag and whatever it justified |
| `media-libs/gst-plugins-base-1.28.10` | `PATCHES` | tag names this axis but the two trees no longer differ on it - ::gentoo caught up; drop the tag and whatever it justified |
| `media-libs/gst-plugins-good-1.28.10` | `PATCHES` | tag names this axis but the two trees no longer differ on it - ::gentoo caught up; drop the tag and whatever it justified |

## What this report does not cover

- `SRC_URI` and `DESCRIPTION` are excluded by design: the first differs
  by construction whenever the version differs, the second is cosmetic.
- Dependency version bounds are compared only at `exact` distance. A newer
  overlay version legitimately raises a minimum.
- The 245 overlay-only packages have no `::gentoo` baseline and are out of
  scope; auditing them against the devmanual is separate work.
