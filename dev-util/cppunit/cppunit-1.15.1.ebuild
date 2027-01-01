# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools flag-o-matic

DESCRIPTION="C++ port of the famous JUnit framework for unit testing"
HOMEPAGE="https://www.freedesktop.org/wiki/Software/cppunit"
SRC_URI="https://dev-www.libreoffice.org/src/cppunit-1.15.1.tar.gz -> cppunit-1.15.1.tar.gz
"

LICENSE="LGPL-2.1"
SLOT="0/1.15"
KEYWORDS="*"
IUSE="doc examples"

BDEPEND="
	doc? (
		app-doc/doxygen[dot]
		media-gfx/graphviz
	)
"

DOCS=( AUTHORS BUGS NEWS README THANKS TODO ChangeLog doc/FAQ )

src_prepare() {
	default
	eautoreconf
}

src_configure() {
	econf 		--disable-werror 		$(use_enable doc dot) 		$(use_enable doc doxygen)
}

src_install() {
	default
	if use doc; then
		mv "${ED}"/usr/share/${PN}/html "${ED}"/usr/share/doc/${PF} || die
		rm -rf "${ED}"/usr/share/${PN} || die
	fi
	find "${ED}" -name '*.la' -delete || die
	if use examples; then
		find examples -iname "*.o" -delete
		insinto /usr/share/${PN}
		doins -r examples
	fi
}