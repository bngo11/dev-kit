# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools flag-o-matic

DESCRIPTION="A C/C++ implementation of a Sass CSS compiler"
HOMEPAGE="https://github.com/sass/libsass"
SRC_URI="https://github.com/sass/libsass/tarball/7037f03fabeb2b18b5efa84403f5a6d7a990f460 -> libsass-3.6.6-7037f03.tar.gz"

LICENSE="MIT"
SLOT="0/1"
KEYWORDS="*"

DOCS=( Readme.md SECURITY.md )

post_src_unpack() {
	if [ ! -d "${S}" ]; then
		mv "${WORKDIR}"/sass-* "${S}" || die
	fi
}

src_prepare() {
	default
	[[ -f VERSION ]] || echo "${PV}" > VERSION
	eautoreconf
}

src_configure() {
	filter-flags -fno-semantic-interposition
	econf --enable-shared
}

src_install() {
	default
	dodoc -r docs
	find "${ED}" -name '*.la' -delete || die
}