# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

PYTHON_COMPAT=(python3_{13..14})
DISTUTILS_USE_PEP517=setuptools

inherit distutils-r1 pypi

DESCRIPTION="Porkbun plugin for certbot"
HOMEPAGE="
	https://github.com/certbot/certbot
	https://pypi.org/project/certbot-dns-porkbun/
	https://letsencrypt.org/
"

# SRC_URI="https://github.com/infinityofspace/${PN//-/_}/archive/refs/tags/v${PV}.tar.gz"
# S="${WORKDIR}/${PN//-/_}-${PV}"

LICENSE="MIT"
SLOT="0"

KEYWORDS="~amd64 ~arm ~arm64 ~ppc64 ~riscv"
RESTRICT="mirror"

PATCHES=(
	"${FILESDIR}/exclude-tests.patch"
)

RDEPEND="$(python_gen_cond_dep '
	app-crypt/certbot[${PYTHON_USEDEP}]
	dev-python/pkb-client[${PYTHON_USEDEP}]
	dev-python/dnspython[${PYTHON_USEDEP}]
	dev-python/tldextract[${PYTHON_USEDEP}]
')"

distutils_enable_tests pytest
distutils_enable_sphinx docs dev-python/sphinx-rtd-theme

src_prepare() {
	default
	touch Readme.md || die
}
