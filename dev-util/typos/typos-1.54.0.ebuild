# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit cargo

DESCRIPTION="Source code spell checker"
HOMEPAGE="https://github.com/crate-ci/typos"
SRC_URI="https://github.com/crate-ci/typos/tarball/83ad6785b516791a8063232fa0d4d45a9a58dabb -> typos-1.54.0-83ad678.tar.gz
https://direct.funtoo.org/5a/7a/76/5a7a76d6d3d9c05fbbb1bce4edc80338920bbe8cde9408a8321a72896845894b1fddd77bdf431e7a3352f8848425d7ddde451b2a6e5e8d03d976a5b33923a0f2 -> typos-1.54.0-funtoo-crates-bundle-e6beb31f451e07dc358ad3b93753d048539964fa2366dcfbea29f6c123a2890f41952e838db8cf8ebe9cc5240775a875eff3f571901e26090766660c927f97c0.tar.gz"

LICENSE="Apache-2.0 Boost-1.0 BSD BSD-2 CC0-1.0 ISC LGPL-3+ MIT Apache-2.0 Unlicense ZLIB"
SLOT="0"
KEYWORDS="*"

DEPEND=""
RDEPEND=""
BDEPEND="virtual/rust"

QA_FLAGS_IGNORED="/usr/bin/typos"

src_unpack() {
	cargo_src_unpack
	rm -rf ${S}
	mv ${WORKDIR}/crate-ci-typos-* ${S} || die
}

src_install() {
	exeinto /usr/bin
	doexe target/release/typos

	local DOCS=(
	docs/design.md
	docs/reference.md
	CHANGELOG.md README.md
	)
	einstalldocs
}