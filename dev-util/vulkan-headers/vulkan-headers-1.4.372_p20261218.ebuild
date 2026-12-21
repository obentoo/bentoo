# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

MY_PN=Vulkan-Headers
# BENTOO-DIVERGENCE: KEYWORDS - ~amd64 only: a bump past ::gentoo is no longer a mirror, so it follows the overlay baseline (amd64, x86-64-v3).
inherit cmake

if [[ ${PV} == *9999* ]]; then
	EGIT_REPO_URI="https://github.com/KhronosGroup/${MY_PN}.git"
	inherit git-r3
else
	EGIT_COMMIT="b32b336a4e540ca06c830c48deee337b6f5bca20"
	SRC_URI="https://github.com/KhronosGroup/${MY_PN}/archive/${EGIT_COMMIT}.tar.gz -> ${P}.tar.gz"
	KEYWORDS="~amd64"
	S="${WORKDIR}"/${MY_PN}-${EGIT_COMMIT}
fi

DESCRIPTION="Vulkan Header files and API registry"
HOMEPAGE="https://github.com/KhronosGroup/Vulkan-Headers"

LICENSE="Apache-2.0"
SLOT="0"
IUSE="test"
RESTRICT="!test? ( test )"

src_prepare() {
	cmake_src_prepare

	# BENTOO-DIVERGENCE: src_prepare - Vulkan-Docs 1.4.370 dropped the beta
	# VK_KHR_portability_subset extension from vulkan_beta.h, but FFmpeg's
	# libavutil/hwcontext_vulkan.c (ffmpeg, ffmpeg-chromium) still lists its
	# name string in optional_device_exts, so every USE=vulkan build fails with
	# "VK_KHR_PORTABILITY_SUBSET_EXTENSION_NAME undeclared". Only the name
	# string is restored -- no structs: FFmpeg never touches them. Exit: drop
	# this once FFmpeg stops referencing the macro (or ::gentoo ships >=1.4.370
	# with its own answer).
	cat >> include/vulkan/vulkan_beta.h <<-'EOF' || die

		/* Bentoo compat: name string of VK_KHR_portability_subset, removed in 1.4.370. */
		#ifndef VK_KHR_PORTABILITY_SUBSET_EXTENSION_NAME
		#define VK_KHR_PORTABILITY_SUBSET_EXTENSION_NAME "VK_KHR_portability_subset"
		#endif
	EOF
}

src_configure() {
	local mycmakeargs=(
		-DVULKAN_HEADERS_ENABLE_MODULE=OFF
		-DVULKAN_HEADERS_ENABLE_TESTS=$(usex test)
	)

	cmake_src_configure
}

src_install() {
	# VULKAN_HEADERS_ENABLE_MODULE doesn't seem to be working so just
	# delete the modules manually
	cmake_src_install
	find "${ED}" -name "*.cppm" -type f -delete || die
}
