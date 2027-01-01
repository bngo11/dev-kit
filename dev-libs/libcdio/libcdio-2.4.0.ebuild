# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools flag-o-matic libtool

DESCRIPTION="A library to encapsulate CD-ROM reading and control"
HOMEPAGE="https://www.gnu.org/software/libcdio/"
SRC_URI="https://github.com/libcdio/libcdio-C/releases/download/2.4.0/libcdio-2.4.0.tar.bz2 -> libcdio-2.4.0.tar.bz2"

LICENSE="FDL-1.2+ GPL-2+ GPL-3+ LGPL-2.1+"
SLOT="0/21"
KEYWORDS="*"
IUSE="cddb +cxx minimal static-libs test"
RESTRICT="!test? ( test )"

RDEPEND="
	!minimal? (
		>=sys-libs/ncurses-5.7-r7:0=
		cddb? ( >=media-libs/libcddb-1.3.2 )
	)
	>=virtual/libiconv-0-r1
"
DEPEND="${RDEPEND}"
BDEPEND="
	dev-perl/Locale-gettext
	sys-apps/help2man
	sys-devel/gettext
	virtual/pkgconfig
	test? ( dev-lang/perl )
"

DOCS=( AUTHORS ChangeLog NEWS.md README.md THANKS )

PATCHES=(
	"${FILESDIR}"/libcdio-2.1.0-ncurses_pkgconfig.patch
)

src_prepare() {
	default
	eautoreconf
	elibtoolize
}

src_configure() {
	filter-lto
	append-lfs-flags
	local util_switch=$(usex minimal --without --with)
	econf 		--disable-maintainer-mode 		--disable-cpp-progs 		--disable-example-progs 		--disable-vcd-info 		$(use_enable cddb) 		$(use_enable cxx) 		$(use_enable static-libs static) 		${util_switch}-{cd-drive,cd-info,cdda-player,cd-read,iso-info,iso-read}
}

src_install() {
	default
	find "${ED}" -type f -name '*.la' -delete || die
}