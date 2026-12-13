# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit cargo

DESCRIPTION="Command-line Git information tool"
HOMEPAGE="https://github.com/o2sh/onefetch"
SRC_URI="https://github.com/o2sh/onefetch/tarball/b5d32e8cbe19df87c5629dd8a11b223f68f91626 -> onefetch-3.4.0-b5d32e8.tar.gz
https://direct.funtoo.org/2e/cd/c3/2ecdc373d522f405389d39e9455fdb8bd6e9ccc0f5946c0ed933bd45007fc184310aa8cd977893605e2f284553e7d3dbbe7fee636e4b54f671a3288e21b23e6f -> onefetch-3.4.0-funtoo-crates-bundle-85931d8ee243f866e82dd1aac52a0bd031ceff1a7ef114003353cbfc2b217c5adb4e76ea2a75bcc40a1de4ffa62ff6c9d15673a136b519ea167665b013d564ab.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="*"

BDEPEND="virtual/rust"

QA_FLAGS_IGNORED="/usr/bin/onefetch"

src_unpack() {
	cargo_src_unpack
	rm -rf ${S}
	mv ${WORKDIR}/o2sh-onefetch-* ${S} || die
}