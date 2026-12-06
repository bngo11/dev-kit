# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit cargo

DESCRIPTION="A Rust compiler front-end for IDEs"
HOMEPAGE="https://rust-analyzer.github.io/ https://github.com/rust-lang/rust-analyzer"
SRC_URI="https://github.com/rust-lang/rust-analyzer/tarball/ba291236b586462d48adc87b4744e1499f68212b -> rust-analyzer-20261130-ba29123.tar.gz
https://direct.funtoo.org/94/7d/8a/947d8a025c070f7ece8857b576509b98fe7169250887145f153feeaad03db634aa13facefb988c0d39f56fd0e0119ce4e965de2d6419f0aacc691d50350029f6 -> rust-analyzer-20261130-funtoo-crates-bundle-b341ee87acb2c676cd02f75d68e343c26b53187b559e2882024e6b8ebf37dd342ab89b99e4546ea1018f21da8fb5165fcef94fa5a861fb5170d41d13e0e2121e.tar.gz"

LICENSE="Apache-2.0 Boost-1.0 BSD BSD-2 CC0-1.0 ISC LGPL-3+ MIT Apache-2.0 Unlicense ZLIB"
SLOT="0"
KEYWORDS="*"

DEPEND=""
RDEPEND=""
BDEPEND="virtual/rust"

QA_FLAGS_IGNORED="/usr/bin/rust-analyzer"

src_unpack() {
	cargo_src_unpack
	rm -rf ${S}
	mv ${WORKDIR}/rust-lang-rust-analyzer-* ${S} || die
}

# To populate a custom version for rust-analyzer use the CFG_RELEASE environmental variable
# If this is not set rust-analyzer --version will return 0.0.0
# Upstream code reference: https://github.com/rust-lang/rust-analyzer/blob/master/crates/rust-analyzer/src/version.rs
src_install() {
	RUST_VERSION="$(rustc --version | awk {'print $2'})"
	CFG_RELEASE="$RUST_VERSION (-standalone-funtoo)" cargo_src_install --path "./crates/rust-analyzer"
	einstalldocs
}