# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit cargo

DESCRIPTION="A Rust compiler front-end for IDEs"
HOMEPAGE="https://rust-analyzer.github.io/ https://github.com/rust-lang/rust-analyzer"
SRC_URI="https://github.com/rust-lang/rust-analyzer/tarball/ff273878e4617eb21b16406673b1fa4faa5b6632 -> rust-analyzer-20261214-ff27387.tar.gz
https://direct.funtoo.org/90/20/c2/9020c2f65dfbc32b42621840b694618a32508eb48404703397179ded09b40efe2a146284945f47852ef9cf498747802cfea227aafc9e46b925e5e7081b48adb0 -> rust-analyzer-20261214-funtoo-crates-bundle-75e3870e1c5c906ae0a08ff55d245d84fc23d5364420c4820289e2c392bc7aa2b972497fbd8069081ab79a9ea09698fc0a186c7514277b61337c0986bc7a7a96.tar.gz"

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