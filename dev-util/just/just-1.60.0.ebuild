# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit cargo

DESCRIPTION="Just a command runner"
HOMEPAGE="https://github.com/casey/just"
SRC_URI="https://github.com/casey/just/tarball/296bc3ccca1ff7ba10d2da156d239c8ee8f5756f -> just-1.60.0-296bc3c.tar.gz
https://direct.funtoo.org/13/7b/95/137b95a0bdd893f2aaa3b24a67ff3917d32ae2dc8c964a88dba5444d5f51e01ceeea4a92179dba9b68df2c838f5d36cd162bfff961d75774292e48ab519051b4 -> just-1.60.0-funtoo-crates-bundle-b3470ac63099b1911a9147f3ec68b08cc66144a9e7c645cfaecd967c0a3de99760f4c198177bf13070d05b5368c7ea174460a7496c83d467238cab7585f26776.tar.gz"

LICENSE="Apache-2.0 Boost-1.0 BSD BSD-2 CC0-1.0 ISC LGPL-3+ MIT Apache-2.0 Unlicense ZLIB"
SLOT="0"
KEYWORDS="*"

DEPEND=""
RDEPEND=""
BDEPEND="virtual/rust"

QA_FLAGS_IGNORED="/usr/bin/just"

src_unpack() {
	cargo_src_unpack
	rm -rf ${S}
	mv ${WORKDIR}/casey-just-* ${S} || die
}

src_install() {
	cargo_src_install

	mkdir ${S}/man
	${S}/target/release/just --man > ${S}/man/just.1
	doman man/just.1

	dodoc README.md
	einstalldocs
}