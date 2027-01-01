# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit preserve-libs

DESCRIPTION="Portable fork of NaCl, a higher-level cryptographic library"
HOMEPAGE="https://libsodium.org"
SRC_URI="https://github.com/jedisct1/libsodium/releases/download/1.0.23-RELEASE/libsodium-1.0.23.tar.gz -> libsodium-1.0.23.tar.gz"

LICENSE="ISC"
SLOT="0/26"
KEYWORDS="*"
IUSE="+asm minimal static-libs +urandom"

src_configure() {
	econf 		$(use_enable asm) 		$(use_enable minimal) 		$(use_enable !urandom blocking-random) 		$(use_enable static-libs static)
}

src_install() {
	default
	find "${ED}" -type f -name "*.la" -delete || die
}

pkg_preinst() {
	preserve_old_lib /usr/$(get_libdir)/libsodium.so.23
}

pkg_postinst() {
	preserve_old_lib_notify /usr/$(get_libdir)/libsodium.so.23
}