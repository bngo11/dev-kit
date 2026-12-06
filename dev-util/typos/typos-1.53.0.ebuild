# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit cargo

DESCRIPTION="Source code spell checker"
HOMEPAGE="https://github.com/crate-ci/typos"
SRC_URI="https://github.com/crate-ci/typos/tarball/530a344fe896d73d3051f14d9985d10463c95fba -> typos-1.53.0-530a344.tar.gz
https://direct.funtoo.org/4c/48/06/4c480644a54d3e9f670f55bbe8eb0d5288c822798553fc403f661dc6a52f70a6098a9b15132610326e4ae13bc4261be433064d0e90ae3f99ccd147ffa24d2248 -> typos-1.53.0-funtoo-crates-bundle-a9775c4079387546dbaa7dd314e5079eeae37d4979590b20d0d317ed002cc9047a160838f7d3b9c64023c384c22863ed2e0084fd29cdcafeaafa4af0d437116c.tar.gz"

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