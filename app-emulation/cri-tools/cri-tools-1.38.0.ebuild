# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit bash-completion-r1 go-module

go-module_set_globals

SRC_URI="https://github.com/kubernetes-sigs/cri-tools/tarball/18a7442f83bfb665f305770f4cefebb8de44abba -> cri-tools-1.38.0-18a7442.tar.gz
https://direct.funtoo.org/2a/e8/76/2ae87642d6daffdac03d58648403de317b9cbff5356fd1f44c81617359fcddf5864a177a3c61e6c184f4b5bcebca42e8543be605fea93f940e10bd5a7bce1718 -> cri-tools-1.38.0-funtoo-go-bundle-d625a8ce1e5ab3f8ccae295cf279ad4f391a3b2d493a1ac5e7883b17a4be2d7df3b0163e27e16cbcb21172cb27fbaf334914073969c2e376bb08803ce1e072c1.tar.gz"

DESCRIPTION="CLI and validation tools for Kubelet Container Runtime (CRI)"
HOMEPAGE="https://github.com/kubernetes-sigs/cri-tools"

LICENSE="Apache-2.0 BSD BSD-2 CC-BY-SA-4.0 ISC MIT MPL-2.0"
SLOT="0"
KEYWORDS="*"

DEPEND="dev-lang/go"

RESTRICT+=" test"

src_unpack() {
	go-module_src_unpack
	if [ ! -d "${S}" ]; then
		mv kubernetes-sigs-cri-tools* "${S}" || die
	fi
}

src_compile() {
	emake VERSION="${PV}"
	./build/bin/linux/amd64/crictl completion bash > "${PN}.bash" || die
	./build/bin/linux/amd64/crictl completion zsh > "${PN}.zsh" || die
}

src_install() {
	dobin ./build/bin/linux/amd64/crictl

	newbashcomp ${PN}.bash ${PN}
	insinto /usr/share/zsh/site-functions
	newins ${PN}.zsh _${PN}

	dodoc -r docs {README,RELEASE,CHANGELOG,CONTRIBUTING}.md
}