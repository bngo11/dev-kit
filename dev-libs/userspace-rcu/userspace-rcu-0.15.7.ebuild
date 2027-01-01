# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools

DESCRIPTION="Userspace RCU (read-copy-update) library"
HOMEPAGE="https://liburcu.org/"
SRC_URI="https://github.com/urcu/userspace-rcu/tarball/bbc6bc94901aebe6380e4e798858b995a8d3fd5d -> userspace-rcu-0.15.7-bbc6bc9.tar.gz"

LICENSE="LGPL-2.1"
SLOT="0/8"
KEYWORDS="*"
IUSE="static-libs test"
RESTRICT="!test? ( test )"

post_src_unpack() {
	if [ ! -d "${S}" ]; then
		mv "${WORKDIR}"/urcu-* "${S}" || die
	fi
}

src_prepare() {
	default
	eautoreconf
}

src_configure() {
	econf 		--enable-shared 		$(use_enable static-libs static)
}

src_install() {
	default
	find "${ED}" -type f -name "*.la" -delete || die
}