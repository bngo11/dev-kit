# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit cargo

DESCRIPTION="A Rust compiler front-end for IDEs"
HOMEPAGE="https://rust-analyzer.github.io/ https://github.com/rust-lang/rust-analyzer"
SRC_URI="https://github.com/rust-lang/rust-analyzer/tarball/28ea28964d5e8630bceedf6edb1bc86b325add4a -> rust-analyzer-20261228-28ea289.tar.gz
https://direct.funtoo.org/92/90/3a/92903a6ec8b6e3627a62bad063106af05d55b787cda451b7f115f3523385a435534a12b31453618db8b91e47ac69d194a260f785e8f261e35feba8f8a30d9af6 -> rust-analyzer-20261228-funtoo-crates-bundle-c0ae2eea68bc44b7328bb0b2a7fb9d5ae2d4b9100d98586963c6842b0f17cae6e1fa633214d320e7789a6432251adb76d2ae4a3b1d85319653d27ff166efcae0.tar.gz"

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