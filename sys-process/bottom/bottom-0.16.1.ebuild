# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit cargo

DESCRIPTION="Yet another cross-platform graphical process/system monitor."
HOMEPAGE="https://github.com/ClementTsang/bottom"
SRC_URI="https://github.com/ClementTsang/bottom/tarball/de5fbae70019ddedbc97055070fadb31fa08e435 -> bottom-0.16.1-de5fbae.tar.gz
https://direct.funtoo.org/64/c0/db/64c0db959c9aa0d8414138ee084451f325ef25ef939d6f8e4866a0cdfe8eebfd600f32a6f72751a93cd339ea0ba3520e14bea805f1313f6a2f1bf0043fba0820 -> bottom-0.16.1-funtoo-crates-bundle-ed7aadf493f9f734f5eb2b07cefb990f4f009f5c8af8911be2d3ed05c093c78fda71cf7d769623506e37f719c5c1f0e482ff6e049c5dfc172694cf38ca819325.tar.gz"

LICENSE="Apache-2.0 Boost-1.0 BSD BSD-2 CC0-1.0 ISC LGPL-3+ MIT Apache-2.0 Unlicense ZLIB"
SLOT="0"
KEYWORDS="*"

DEPEND=""
RDEPEND=""
BDEPEND="virtual/rust"

DOCS=( README.md CHANGELOG.md )

QA_FLAGS_IGNORED="/usr/bin/btm"

src_unpack() {
	cargo_src_unpack
	rm -rf ${S}
	mv ${WORKDIR}/ClementTsang-bottom-* ${S} || die
}

src_install() {
	cargo_src_install
	einstalldocs
}