# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools

DESCRIPTION="Library for asynchronous I/O readiness notification"
HOMEPAGE="https://github.com/buytenh/ivykis"
SRC_URI="https://github.com/buytenh/ivykis/tarball/ed4c231aa4b0d4fa6682b451979fec740303c6fa -> ivykis-0.43.2-ed4c231.tar.gz"

LICENSE="LGPL-2.1"
SLOT="0"
KEYWORDS="*"
IUSE="static-libs"

post_src_unpack() {
	if [ ! -d "${S}" ]; then
		mv "${WORKDIR}"/buytenh-* "${S}" || die
	fi
}

src_prepare() {
	default
	eautoreconf
}

src_configure() {
	econf 		--cache-file="${S}"/config.cache 		$(use_enable static-libs static)
}

src_install() {
	default
	find "${ED}" -name "*.la" -delete || die
}