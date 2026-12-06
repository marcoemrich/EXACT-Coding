# Python + pytest

## Prerequisites

- Python 3.11 or higher (`python3 --version`; on Windows `python --version`
  or `py -3 --version`)
- The `venv` module (`python3 -m venv --help`)

On Debian and Ubuntu the standard library's `venv` lives in a separate package,
so a stock `python3` fails with `ensurepip is not available`. Install it
explicitly:

```bash
sudo apt install python3-venv
```

On macOS the python.org installer and Homebrew's `python@3.12` both include it.

On Windows, install Python from python.org (it includes `venv` and the `py`
launcher) and Git for Windows, whose Git Bash runs `setup.sh`. Setup tries
`python3`, `python` and `py -3` in that order and uses the first one that
actually starts, so the Microsoft Store's `python3` alias does not get in the
way.

## Install

```bash
./setup.sh python-pytest
```

Setup creates a `.venv/` in the repository root and installs the pinned
versions from `requirements.txt`, so every participant gets identical tools.
Activate it once per shell:

```bash
source .venv/bin/activate        # Linux, macOS
source .venv/Scripts/activate    # Git Bash on Windows
```

```powershell
.venv\Scripts\Activate.ps1       # PowerShell on Windows
```

Without activation, prefix the commands below with `.venv/bin/`
(`.venv\Scripts\` on Windows).

## Commands

| Purpose | Command |
|---|---|
| Run the suite | `pytest` |
| Single test file | `pytest tests/test_example.py` |
| Lint and smell report | `ruff check src/` |
| Cognitive complexity report | `complexipy src/` |

Your IDE's test runner works as well (PyCharm, or VS Code with the Python
extension). Point it at the `.venv` interpreter.

## Expected output

`./setup.sh` ends with the example test:

```
tests/test_example.py .                                                  [100%]

============================== 1 passed in 0.01s ===============================
```

Once you have worked through exercises you will see more tests than this. What
matters is that the suite passes and no test fails.

## Notes for the workflow

- Sources live in `src/`, tests in `tests/`, test files are named
  `test_*.py`. `pyproject.toml` sets `pythonpath = ["src"]`, so a test imports
  production code by module name with no package prefix.
- Inactive test-list entries are `@pytest.mark.skip`.
- `pyproject.toml` carries the measurements and smells for the end-refactor
  pass. `ruff` reports the smells; `complexipy` reports cognitive complexity per
  function, so those scores are measurements, not smells.
- Ruff reports, it does not gate the suite. The refactor decision stays with you
  and the agent.
