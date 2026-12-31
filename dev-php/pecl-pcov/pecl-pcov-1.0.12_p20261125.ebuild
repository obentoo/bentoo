# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PHP_EXT_NAME="pcov"
PHP_EXT_INI="yes"
PHP_EXT_ZENDEXT="no"
PHP_EXT_INIFILE="pcov.ini"

USE_PHP="php8-2 php8-3 php8-4 php8-5 php8-6"

inherit php-ext-source-r3

# Snapshot because 1.0.12, the newest release, does not compile against PHP 8.6
# (INI_BOOL, INI_INT and INI_STR are gone): https://github.com/krakjoe/pcov/issues/138
EGIT_COMMIT="3795c08561d69ca7f55f693492de59a65a6a182d"

DESCRIPTION="Self-contained code coverage driver for PHP, faster than Xdebug"
HOMEPAGE="https://github.com/krakjoe/pcov https://pecl.php.net/package/pcov"
SRC_URI="https://github.com/krakjoe/pcov/archive/${EGIT_COMMIT}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/pcov-${EGIT_COMMIT}"
# The eclass took its copy of S at inherit time, before the line above.
PHP_EXT_S="${S}"

LICENSE="PHP-3.01"
SLOT="0"
KEYWORDS="~amd64"

pkg_postinst() {
	elog "pcov is installed switched off, so PHP keeps its normal speed."
	elog "Switch it on for one test run with:"
	elog "  php -d pcov.enabled=1 vendor/bin/phpunit --coverage-text"
	elog "While it is on, Xdebug and phpdbg cannot be used in the same process."
}
