# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit cargo

DESCRIPTION="Command-line Git information tool"
HOMEPAGE="https://github.com/o2sh/onefetch"
SRC_URI="https://github.com/o2sh/onefetch/tarball/89b622d3d5c777a16d1344f92198f09984d217ca -> onefetch-3.6.0-89b622d.tar.gz
https://direct.funtoo.org/b3/3c/92/b33c92e11ed694005675e4dd2e70a3399c043e86ba03520d9e9e6784c836100dcb40984b276193dac898b6b9a6ef170caac2207acfd3dcf9ec72ccdfb4b296c6 -> onefetch-3.6.0-funtoo-crates-bundle-a452240a122969641864ea602157bcd034d6f4429a26148f5fe5fb55d1f544a351f6400f69051e04d0a037ac53beb0459ba259c1a0fe209fa41896ac6ac0652f.tar.gz"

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