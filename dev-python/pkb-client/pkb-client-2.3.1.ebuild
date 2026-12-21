# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_USE_PEP517=standalone
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1 pypi

DESCRIPTION="Python client for the Porkbun API"
HOMEPAGE="
	https://pypi.org/project/pkb-client/
"

LICENSE=""
SLOT="0"
KEYWORDS="~amd64 ~arm ~arm64 ~ppc64 ~riscv"
RESTRICT="mirror"

RDEPEND="$(python_gen_cond_dep '
	dev-python/dnspython[${PYTHON_USEDEP}]
	dev-python/requests[${PYTHON_USEDEP}]
')"

BDEPEND="$(python_gen_cond_dep '
	test? (
		dev-python/sphinx[${PYTHON_USEDEP}]
		dev-python/responses
		dev-python/ruff
	)
')"

PATCHES=(
	"${FILESDIR}/exclude-tests.patch"
)

src_prepare() {
	default
	touch Readme.md
}

distutils_enable_tests pytest
