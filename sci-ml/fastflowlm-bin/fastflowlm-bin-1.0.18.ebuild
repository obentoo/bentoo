# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="LLM runtime for AMD Ryzen AI NPUs (prebuilt binaries)"
HOMEPAGE="https://fastflowlm.com/
	https://github.com/ROCm/FastFlowLM"
SRC_URI="https://github.com/ROCm/FastFlowLM/releases/download/v${PV}/fastflowlm_${PV}_linux.tar.gz
	-> ${P}.tar.gz"
# The tarball has no top-level directory.
S="${WORKDIR}"

# FastFlowLM itself, its NPU kernels and its engines are MIT; the others cover
# what is linked in or bundled, per THIRD_PARTY_NOTICES.txt (XRT is Apache-2.0).
LICENSE="MIT Apache-2.0 Boost-1.0 BSD BSD-2 IJG Unicode-3.0 ZLIB"
SLOT="0"
KEYWORDS="-* ~amd64"
RESTRICT="mirror strip"

# The engines link libgomp. The floor on glibc is the newest symbol version
# used by flm-real and lib/*.so (GLIBC_2.39). flm-real was linked against a
# curl with versioned symbols: on Gentoo the loader prints "no version
# information available" for libcurl.so.4 and flm runs normally.
RDEPEND="
	app-misc/ca-certificates
	net-misc/curl
	sys-apps/util-linux
	>=sys-devel/gcc-14:*[openmp]
	elibc_glibc? ( >=sys-libs/glibc-2.39 )
"

QA_PREBUILT="opt/fastflowlm/*"

src_prepare() {
	default

	# XRT's emulation shims need libprotobuf.so.32, which Gentoo does not
	# ship. XRT loads them only for FPGA emulation, never for an NPU.
	rm lib/libxrt_{hw,sw}emu.so* lib/x86_64-linux-gnu/libxrt_{hw,sw}emu.so* || die

	# Development files of the model-extension interface.
	rm -r include lib/cmake || die
}

src_install() {
	# Upstream's portable tree must stay together: the flm wrapper finds
	# flm-real, lib/ and xclbins/ relative to its own resolved path.
	insinto /opt/fastflowlm
	doins -r lib share xclbins model_info.json model_list.json

	exeinto /opt/fastflowlm
	doexe flm flm-real

	dosym -r /opt/fastflowlm/flm /usr/bin/flm

	dodoc THIRD_PARTY_NOTICES.txt
}

pkg_postinst() {
	elog "flm needs an AMD Ryzen AI NPU (XDNA2), a kernel with"
	elog "CONFIG_DRM_ACCEL_AMDXDNA (7.0 or newer) and the amdnpu firmware from"
	elog "sys-kernel/linux-firmware. Check the setup with: flm validate"
	elog
	elog "The NPU driver pins memory. If 'ulimit -l' is not 'unlimited', raise"
	elog "memlock in /etc/security/limits.conf and log in again."
	elog
	elog "Models are downloaded from Hugging Face to ~/.config/flm; set"
	elog "FLM_MODEL_PATH to keep them elsewhere."
}
