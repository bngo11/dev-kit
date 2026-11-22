# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit cargo

DESCRIPTION="Cross-platform Rust rewrite of the GNU coreutils"
HOMEPAGE="https://github.com/uutils/coreutils https://uutils.github.io/coreutils/docs/"
SRC_URI="https://github.com/uutils/coreutils/tarball/e9d0df0eb4af93fb8479802bef8f1d351727bb02 -> coreutils-0.13.0-e9d0df0.tar.gz
https://direct.funtoo.org/d1/1e/32/d11e3209c2f9b35b88da844393fc72992ffecc6474468588dbe832275aacf0e1ea550c4519b0328b60938e071a48ab603a53e7ba0d491bb6e2782ab7dd491537 -> uutils-coreutils-0.13.0-funtoo-crates-bundle-8bcacbce58a944e35467afd19830bd6f09a699dc2211814c4d390c2d1ed75f2acc66b6abf03ce5d79c9e2534cc9de2ee1df49a29384f3dbde9cba2c540a5a446.tar.gz"

LICENSE="Apache-2.0 Boost-1.0 BSD BSD-2 CC0-1.0 ISC LGPL-3+ MIT Apache-2.0 Unlicense ZLIB"
SLOT="0"
KEYWORDS="*"

DEPEND=""
RDEPEND=""
BDEPEND="virtual/rust"

DOCS=( README.md )

QA_FLAGS_IGNORED="/usr/bin/coreutils"

src_unpack() {
	cargo_src_unpack
	rm -rf ${S}
	mv ${WORKDIR}/uutils-coreutils-* ${S} || die
}

src_configure() {
	cargo_src_configure --features unix
}

src_install() {
	cargo_src_install
	einstalldocs
}