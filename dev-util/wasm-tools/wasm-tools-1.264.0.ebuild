# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit cargo

DESCRIPTION=" CLI and Rust libraries for low-level manipulation of WebAssembly modules "
HOMEPAGE="https://github.com/bytecodealliance/wasm-tools"
SRC_URI="https://github.com/bytecodealliance/wasm-tools/tarball/9929c14cfcaf56a0024eb43f7e41495bcda14cbc -> wasm-tools-1.264.0-9929c14.tar.gz
https://direct.funtoo.org/43/7b/57/437b578b4c24d15baf085dc92467d86f727bd244947d8581794ab7225712d15702d22db166a8c43d7e20a9c7d8498ca63bccb62f9a1164616e6c5d21e2c78d13 -> wasm-tools-1.264.0-funtoo-crates-bundle-31d85e6c11b12fa9f7d8c9704b536bc6a58f1f880da58ebbcfeffd1c8daa669e7914db9ef6042dc752e6027d1d0a4c1633be59f19a2a789f4fa4282b95c51a16.tar.gz"

LICENSE="Apache-2.0 Boost-1.0 BSD BSD-2 CC0-1.0 ISC LGPL-3+ MIT Apache-2.0 Unlicense ZLIB"
SLOT="0"
KEYWORDS="*"

DOCS=( README.md )

QA_FLAGS_IGNORED="/usr/bin/wasm-tools"

src_unpack() {
	cargo_src_unpack
	rm -rf ${S}
	mv ${WORKDIR}/bytecodealliance-wasm-tools-* ${S} || die
}

src_install() {
	cargo_src_install
	einstalldocs
}