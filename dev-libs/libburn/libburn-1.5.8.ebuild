# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools

DESCRIPTION="Open-source library for reading, mastering and writing optical discs"
HOMEPAGE="https://dev.lovelyhq.com/libburnia/web/wiki/Libburn"
SRC_URI="https://files.libburnia-project.org/releases/libburn-1.5.8.tar.gz -> libburn-1.5.8.tar.gz
"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="*"
IUSE="debug static-libs"

BDEPEND="virtual/pkgconfig"

src_prepare() {
	default
	eautoreconf
}

src_configure() {
	econf 		$(use_enable static-libs static) 		--disable-track-src-odirect 		--disable-dvd-obs-64k 		--disable-dvd-obs-pad 		--disable-pkg-check-modules 		--disable-libcdio 		--enable-versioned-libs 		--disable-ldconfig-at-install 		$(use_enable debug)
}

src_install() {
	default
	dodoc CONTRIBUTORS doc/{comments,*.txt}
	docinto cdrskin
	dodoc cdrskin/{*.txt,README}
	docinto cdrskin/html
	dodoc cdrskin/cdrskin_eng.html
	find "${ED}" -name '*.la' -delete || die
}