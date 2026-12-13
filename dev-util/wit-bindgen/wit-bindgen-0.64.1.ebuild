# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit cargo

DESCRIPTION="A language binding generator for WebAssembly interface types"
HOMEPAGE="https://github.com/bytecodealliance/wit-bindgen"
SRC_URI="https://github.com/bytecodealliance/wit-bindgen/tarball/ca4140d3b8d0c4f981be9eb01f620115446cc0bc -> wit-bindgen-0.64.1-ca4140d.tar.gz
https://direct.funtoo.org/60/66/8e/60668ef1211a0b10c0fe5e7bb2c8074d8b21f7c7125f34ff39ac2a66b93d0b5f305613abb4b37b5fefa34ebf71666751476cce81ec7ca1fb6a6264d9461e61d4 -> wit-bindgen-0.64.1-funtoo-crates-bundle-8ba6ab695779fb55f32120e0176a6cdbafcbb704932cb6b83462b5cda6c13b6ce623e2795f3da357cbba87d2958bce38c8567bbac4ace809b21204070a6894aa.tar.gz"

LICENSE="Apache-2.0 Boost-1.0 BSD BSD-2 CC0-1.0 ISC LGPL-3+ MIT Apache-2.0 Unlicense ZLIB"
SLOT="0"
KEYWORDS="*"

DOCS=( README.md )

QA_FLAGS_IGNORED="/usr/bin/wit-bindgen"

src_unpack() {
	cargo_src_unpack
	rm -rf ${S}
	mv ${WORKDIR}/bytecodealliance-wit-bindgen-* ${S} || die
}

src_install() {
	cargo_src_install
	einstalldocs
}