# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit cargo

DESCRIPTION="Command-line Git information tool"
HOMEPAGE="https://github.com/o2sh/onefetch"
SRC_URI="https://github.com/o2sh/onefetch/tarball/64e5d2b9e766faf3e454b7520b4d509a0cb510f5 -> onefetch-3.5.0-64e5d2b.tar.gz
https://direct.funtoo.org/10/19/b8/1019b8fa6cf6274e47c4d64b1fe44cc405fffc5fc7c7064badab1c8791ed9fa1519ea610c6341fcf933104d1280d2104945ceaab76f00c4a10cba85de42e8613 -> onefetch-3.5.0-funtoo-crates-bundle-2f95c4214880f8750ed4f10c65de5e608925a5c64347f70bbf7888900f484a35078aa12b597a468ab420c9d3be7762f150ea6f7cdc2e0f48ead236932d1e44c4.tar.gz"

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