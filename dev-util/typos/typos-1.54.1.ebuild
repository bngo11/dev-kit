# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit cargo

DESCRIPTION="Source code spell checker"
HOMEPAGE="https://github.com/crate-ci/typos"
SRC_URI="https://github.com/crate-ci/typos/tarball/d54990fd889907c6ba191fbe393a529b46d8fd92 -> typos-1.54.1-d54990f.tar.gz
https://direct.funtoo.org/50/57/0d/50570df4982b37e444dc1ec2c8cc7530867282d8daacd2142b61557f0efbab1ecf3f1d1f3e43b4612f150b0aba1d8bbed4ed720b871a4753ec01c7f604bcccc5 -> typos-1.54.1-funtoo-crates-bundle-7c4244c0d977bd3efc0b1c997a49de6bf044c4815c1406ada34cee4ea9874f12ec9d5c2f883c591142ad2b42c0f9878bdcc3efb38ba2b03b5d5bbd0b668b84e5.tar.gz"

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