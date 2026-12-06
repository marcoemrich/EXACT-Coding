#!/usr/bin/env bash
set -euo pipefail

# The interpreter has a different name per platform: `python3` on Linux and
# macOS, `python` or the `py` launcher on Windows, where `python3` is often
# only the Microsoft Store alias, which exists on the PATH but does not run.
# So a candidate counts only if it actually starts and is new enough.
PYTHON=()
too_old=""
for candidate in "python3" "python" "py -3"; do
  read -r -a cmd <<<"$candidate"
  command -v "${cmd[0]}" >/dev/null 2>&1 || continue
  version=$("${cmd[@]}" -c 'import sys; print("%d.%d" % sys.version_info[:2])' 2>/dev/null) || continue
  if "${cmd[@]}" -c 'import sys; sys.exit(sys.version_info < (3, 11))' 2>/dev/null; then
    PYTHON=("${cmd[@]}")
    break
  fi
  too_old="$version"
done
if [ ${#PYTHON[@]} -eq 0 ]; then
  if [ -n "$too_old" ]; then
    echo "Python $too_old is too old; this template needs 3.11 or higher." >&2
  else
    echo "Missing Python (tried python3, python, py -3)." >&2
  fi
  echo "See templates/python-pytest/SETUP.md for prerequisites." >&2
  exit 1
fi

# `-m venv` needs the standard library's ensurepip, which Debian and Ubuntu
# split into a separate package. Check before creating the environment so the
# failure names the missing package instead of a stack trace.
"${PYTHON[@]}" -c 'import ensurepip' 2>/dev/null || {
  echo "python -m venv is unavailable (ensurepip missing)." >&2
  echo "On Debian and Ubuntu: sudo apt install python3-venv" >&2
  echo "See templates/python-pytest/SETUP.md for prerequisites." >&2
  exit 1
}

"${PYTHON[@]}" -m venv .venv

# A venv puts its interpreter in bin/ on Linux and macOS, in Scripts/ on Windows.
VENV_PYTHON=.venv/bin/python
[ -e "$VENV_PYTHON" ] || VENV_PYTHON=.venv/Scripts/python

# `python -m pip`, not the pip executable: on Windows pip cannot replace its
# own running .exe when it upgrades itself.
"$VENV_PYTHON" -m pip install --quiet --upgrade pip
"$VENV_PYTHON" -m pip install --quiet -r requirements.txt
