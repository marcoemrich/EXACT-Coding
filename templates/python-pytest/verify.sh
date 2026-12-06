#!/usr/bin/env bash
set -euo pipefail
# A venv puts its interpreter in bin/ on Linux and macOS, in Scripts/ on Windows.
VENV_PYTHON=.venv/bin/python
[ -e "$VENV_PYTHON" ] || VENV_PYTHON=.venv/Scripts/python
"$VENV_PYTHON" -m pytest
