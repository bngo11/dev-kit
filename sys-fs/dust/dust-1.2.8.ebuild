# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit bash-completion-r1 cargo

DESCRIPTION="A more intuitive version of du in rust"
HOMEPAGE="https://github.com/bootandy/dust"
SRC_URI="https://github.com/bootandy/dust/tarball/09f8f43d21d5706baa62375c966fbe33c29a38f1 -> dust-1.2.8-09f8f43.tar.gz
https://direct.funtoo.org/ac/b6/42/acb642df424743be29337a5f5351dc3fa64711202da9e96fcc322992ddbb776d9173ed5c7c9ec372f8a29e4983eef52048a557216aae7e23c7b6d068730a1ab0 -> dust-1.2.8-funtoo-crates-bundle-a6f4001e6d74a02ef25278ffe3b6b48a1a507536fa960306ce343e90b5ca72b15db05fdf3a4e5841c37e69d3089391e2b66463188a7daa49853a1400d380eb44.tar.gz"

LICENSE="Apache-2.0 Boost-1.0 BSD BSD-2 CC0-1.0 ISC LGPL-3+ MIT Apache-2.0 Unlicense ZLIB"
SLOT="0"
KEYWORDS="*"

DEPEND=""
RDEPEND=""
BDEPEND="virtual/rust"

DOCS=( README.md )

QA_FLAGS_IGNORED="/usr/bin/dust"

src_unpack() {
	cargo_src_unpack
	rm -rf ${S}
	mv ${WORKDIR}/bootandy-dust-* ${S} || die
}

src_install() {
	cargo_src_install
	einstalldocs

	doman man-page/dust.1

	newbashcomp completions/dust.bash dust

	insinto /usr/share/fish/vendor_completions.d/
	doins completions/dust.fish
}