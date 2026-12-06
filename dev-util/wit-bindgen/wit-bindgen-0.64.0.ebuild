# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit cargo

DESCRIPTION="A language binding generator for WebAssembly interface types"
HOMEPAGE="https://github.com/bytecodealliance/wit-bindgen"
SRC_URI="https://github.com/bytecodealliance/wit-bindgen/tarball/d3a219cef1d86334ea77c13a82375add4fe6d5c0 -> wit-bindgen-0.64.0-d3a219c.tar.gz
https://direct.funtoo.org/92/ad/da/92addac6538445f1770f50bc9983443540c5f8d91c5129db954ca34d6b66598d8f6fcb33365bf84ddcd459beaf1dfa9c04f78e29b4333b17275e103b7e340c3d -> wit-bindgen-0.64.0-funtoo-crates-bundle-8ba6ab695779fb55f32120e0176a6cdbafcbb704932cb6b83462b5cda6c13b6ce623e2795f3da357cbba87d2958bce38c8567bbac4ace809b21204070a6894aa.tar.gz"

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