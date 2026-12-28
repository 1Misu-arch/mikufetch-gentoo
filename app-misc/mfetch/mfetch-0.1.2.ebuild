# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Simpliest fetch written on Rust"
HOMEPAGE="https://github.com/1Misu-arch/mikufetch"
SRC_URI="https://github.com/1Misu-arch/mikufetch/archive/refs/heads/main.tar.gz -> ${P}.tar.gz"

S="${WORKDIR}/mikufetch-main"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND="|| ( dev-lang/rust dev-lang/rust-bin )"

src_compile() {
	rustc -O mfetch.rs -o mfetch || die "Compilation failed"
}

src_install() {
	dobin mfetch
}
