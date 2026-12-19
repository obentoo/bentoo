# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# Upstream keeps its metadata in setup.py (name, deps, entry points); the
# pyproject.toml here only carries black/isort/mypy/bandit/pytest/uv config and
# has no [project] table, so the backend is plain setuptools.
DISTUTILS_USE_PEP517=setuptools
# Up to 0.27.1 this was python3_14 only, held there by sci-ml/transformers and
# sci-ml/accelerate (python3_{12..14}, on top of sci-ml/pytorch).  GAIA no
# longer imports either, nor torch: every model is served by Lemonade, and
# upstream dropped both from install_requires.  Nothing left in the graph
# narrows the range.
PYTHON_COMPAT=( python3_{12..15} )
# An application, not a library: one interpreter is enough.
DISTUTILS_SINGLE_IMPL=1

# The pypi eclass normalizes ${PN} to the sdist name (amd-gaia -> amd_gaia) and
# sets both SRC_URI and S from it, so neither is declared here.
inherit distutils-r1 pypi

DESCRIPTION="Agent framework that runs locally against an OpenAI-compatible LLM server"
HOMEPAGE="https://github.com/amd/gaia https://pypi.org/project/amd-gaia/"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

# IUSE maps upstream extras_require, but only the extras whose every dependency
# already exists in ::gentoo or ::bentoo.  The rest are deliberately absent:
#
#   image    -> dev-python/term-image missing
#   litellm  -> dev-python/litellm missing
#   mcp      -> dev-python/mcp missing (starlette and uvicorn are present)
#   telegram -> dev-python/python-telegram-bot missing
#   blender  -> the standalone `bpy` module is missing (media-gfx/blender does
#               not install an importable bpy for the system interpreter)
#   audio    -> torchaudio missing (sci-ml/pytorch and sci-ml/torchvision exist)
#   rag      -> faiss-cpu, pymupdf, python-pptx and python-docx all missing
#   ui       -> the rag set above plus sentence-transformers, all missing
#   eval     -> dev-python/anthropic missing
#   talk     -> sounddevice, openai-whisper and kokoro missing
#   youtube  -> llama-index-readers-youtube-transcript missing
#
#   dev / lint / publish are upstream's own toolchains (pytest, black, mypy,
#   build, twine) and are not runtime features, so they are not USE flags.
IUSE="api"

# install_requires, minus three entries:
#   pywin32    -> its marker is sys_platform == "win32".
#   anthropic  -> not packaged; imported lazily, only by the Claude provider
#                 (gaia.llm.providers.claude) and by gaia.eval.
#   discord.py -> not packaged; imported lazily, only by the Discord transport
#                 (gaia.messaging.discord).
# Both features report the missing module when selected; nothing else needs
# them.  Upper bounds upstream sets against a future major are kept, except
# watchdog <7: setup.py sets it for a bug in 7.0.0's Windows change reader
# (DirectoryChangeReader), which does not exist on Linux, and ::gentoo no longer
# has 6.x.
RDEPEND="
	$(python_gen_cond_dep '
		dev-python/aiohttp[${PYTHON_USEDEP}]
		>=dev-python/apscheduler-3.10.0[${PYTHON_USEDEP}]
		<dev-python/apscheduler-4[${PYTHON_USEDEP}]
		dev-python/beautifulsoup4[${PYTHON_USEDEP}]
		>=dev-python/charset-normalizer-3.0[${PYTHON_USEDEP}]
		>=dev-python/cryptography-49.0.0[${PYTHON_USEDEP}]
		>=dev-python/httpx-0.27.0[${PYTHON_USEDEP}]
		<dev-python/httpx-1[${PYTHON_USEDEP}]
		>=dev-python/idna-3.0[${PYTHON_USEDEP}]
		>=dev-python/keyring-24.0.0[${PYTHON_USEDEP}]
		<dev-python/keyring-26[${PYTHON_USEDEP}]
		>=dev-python/numpy-1.24.0[${PYTHON_USEDEP}]
		>=dev-python/openai-1.58.0[${PYTHON_USEDEP}]
		>=dev-python/pillow-9.0.0[${PYTHON_USEDEP}]
		>=dev-python/psutil-5.9.0[${PYTHON_USEDEP}]
		>=dev-python/pydantic-2.9.2[${PYTHON_USEDEP}]
		>=dev-python/python-dateutil-2.8.2[${PYTHON_USEDEP}]
		dev-python/python-dotenv[${PYTHON_USEDEP}]
		>=dev-python/pyyaml-6.0.1[${PYTHON_USEDEP}]
		>=dev-python/requests-2.32.3[${PYTHON_USEDEP}]
		dev-python/rich[${PYTHON_USEDEP}]
		>=dev-python/tavily-python-0.5.0[${PYTHON_USEDEP}]
		>=dev-python/tomli-w-1.0.0[${PYTHON_USEDEP}]
		>=dev-python/truststore-0.10.3[${PYTHON_USEDEP}]
		>=dev-python/tzlocal-4.0[${PYTHON_USEDEP}]
		>=dev-python/watchdog-2.1.0[${PYTHON_USEDEP}]
	')
	api? (
		$(python_gen_cond_dep '
			>=dev-python/fastapi-0.115.0[${PYTHON_USEDEP}]
			>=dev-python/python-multipart-0.0.9[${PYTHON_USEDEP}]
			>=dev-python/uvicorn-0.32.0[${PYTHON_USEDEP}]
		')
	)
"
# dev-python/tomli is deliberately absent from RDEPEND.  Upstream guards it with
# python_version < '3.11' because from 3.11 on the same parser is tomllib in the
# stdlib, and this tree's live implementations start at 3.12 — so no interpreter
# we build for can ever need it.  Restore the dep only if PYTHON_COMPAT is ever
# widened below 3.11.

# The whole tests/ directory in the sdist talks to a live Lemonade server:
# 15 of the 16 files reference a lemonade endpoint, localhost or an API key
# (tests/test_lemonade_health.py drives requests against the running server's
# /health), and pyproject.toml marks the rest as integration / real_model /
# network.  None of that is reachable from the build sandbox.
RESTRICT="test"

# src/gaia/apps/webui/dist/ is shipped pre-bundled in the sdist (minified JS/CSS
# plus woff2 fonts) and is installed as package_data.  There is no npm/node step
# to run and no sources to rebuild it from — do NOT add a nodejs build phase.

pkg_postinst() {
	elog "GAIA does not serve models itself: it drives an OpenAI-compatible"
	elog "server.  The backend packaged in this overlay is sci-ml/lemonade;"
	elog "point GAIA at it with GAIA_BASE_URL or gaia's own configuration."
	if ! use api; then
		elog
		elog "USE=api adds fastapi/uvicorn/httpx, needed by the local REST"
		elog "server (gaia api) and by the browser UI it serves."
	fi
}
