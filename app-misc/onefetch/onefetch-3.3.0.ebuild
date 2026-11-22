# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit cargo

DESCRIPTION="Command-line Git information tool"
HOMEPAGE="https://github.com/o2sh/onefetch"
SRC_URI="https://github.com/o2sh/onefetch/tarball/8b63584a505a3225ff85dc7144c910eb48f5c12a -> onefetch-3.3.0-8b63584.tar.gz
https://direct.funtoo.org/58/94/cf/5894cfff428610190f39a7ccd64192a8b305566c784f189acb3f823d28320408dc7af6d0c67b946c9c303d255599089c25bbff41ffb0bebed938c44362ff68e4 -> onefetch-3.3.0-funtoo-crates-bundle-fe317fcf6819b1c66c6771b1b078d32816d3f975583b87f7dc26b54a05eae9b441ed0017c7ca4cbc3381ae108b782fa38fe3d2c0c6585d10776eaedb4a308921.tar.gz"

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