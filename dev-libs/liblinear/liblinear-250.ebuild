# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit multilib toolchain-funcs

DESCRIPTION="A Library for Large Linear Classification"
HOMEPAGE="https://www.csie.ntu.edu.tw/~cjlin/liblinear/ https://github.com/cjlin1/liblinear"
SRC_URI="https://github.com/cjlin1/liblinear/tarball/491c9f1188b97ba70847c70a68be363d186ddf9d -> liblinear-250-491c9f1.tar.gz"

LICENSE="BSD"
SLOT="0/6"
KEYWORDS="*"

post_src_unpack() {
	if [ ! -d "${S}" ]; then
		mv "${WORKDIR}"/cjlin1-* "${S}" || die
	fi
}

src_prepare() {
	default
	sed -i -e '/^CFLAGS/d;/^CXXFLAGS/d' blas/Makefile || die
	sed -i 		-e 's|make|$(MAKE)|g' 		-e '/$(LIBS)/s|$(CFLAGS)|& $(LDFLAGS)|g' 		-e '/^CFLAGS/d;/^CXXFLAGS/d' 		-e 's|$(SHARED_LIB_FLAG)|& $(LDFLAGS)|g' 		Makefile || die
}

src_compile() {
	emake 		CC="$(tc-getCC)" 		CXX="$(tc-getCXX)" 		CFLAGS="${CFLAGS} -fPIC" 		CXXFLAGS="${CXXFLAGS} -fPIC" 		AR="$(tc-getAR)" 		RANLIB="$(tc-getRANLIB)" 		lib all
}

src_install() {
	local shver
	shver=$(sed -n 's/^SHVER = //p' Makefile)
	dolib.so ${PN}$(get_libname ${shver})
	dosym ${PN}$(get_libname ${shver}) /usr/$(get_libdir)/${PN}$(get_libname)
	newbin predict ${PN}-predict
	newbin train ${PN}-train
	doheader linear.h
	dodoc README
}