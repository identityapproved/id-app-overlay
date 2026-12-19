# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit git-r3 meson

DESCRIPTION="Maintained fork of tofi, a tiny dmenu/rofi replacement for wlroots"
HOMEPAGE="https://github.com/identityapproved/tofi-ng"
EGIT_REPO_URI="https://github.com/identityapproved/tofi-ng.git"

LICENSE="MIT"
SLOT="0"
IUSE="+man"

# The fork keeps upstream's binary names (tofi, tofi-run, tofi-drun).
RDEPEND="
	!gui-apps/tofi
	dev-libs/glib
	dev-libs/wayland
	media-libs/freetype:2
	media-libs/harfbuzz
	x11-libs/cairo
	x11-libs/pango
	x11-libs/libxkbcommon
"
DEPEND="
	${RDEPEND}
	dev-libs/wayland-protocols
	elibc_musl? ( sys-libs/fts-standalone )
"
BDEPEND="
	dev-util/wayland-scanner
	virtual/pkgconfig
	man? ( app-text/scdoc )
"

src_configure() {
	local emesonargs=(
		$(meson_feature man man-pages)
	)
	meson_src_configure
}
