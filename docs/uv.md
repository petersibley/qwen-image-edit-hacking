# uv.md

# Python Dependency & Environment Management with `uv` (macOS)

We are standardizing on **`uv`** as the primary tool for Python dependency, environment, and version management on **macOS**.  

---

## Why `uv`?
- Unified replacement for `pip`, `pip-tools`, `pipx`, `virtualenv`, and parts of `pyenv` / `poetry`.
- 10–100× faster than `pip` (Rust implementation, aggressive caching).
- Works with standard `requirements.txt` and `pyproject.toml`.
- Eliminates need for `easy_install` (deprecated) and reduces reliance on `pip`.

---

## Relationship to `pip` and `easy_install`
- **`easy_install`** → obsolete. Do not use.  
- **`pip`** → still works, but slower and less capable.  
- **`uv`** → preferred tool. Fully compatible with pip workflows (`uv pip install`, `uv pip compile`, etc.) while adding higher-level project and tool management.

---

## Agent Instructions
You are a coding agent working on **macOS**.  
When managing Python dependencies, environments, versions, or tools, **always use [`uv`](https://github.com/astral-sh/uv)**.  
Do **not** suggest `pip`, `easy_install`, `virtualenv`, or other legacy tools unless explicitly asked for backward compatibility.  

### Key Rules
- Use `uv` as the **authoritative tool** for all Python environment and dependency management.
- Treat `pip` as legacy; translate its commands to `uv pip …` where possible.
- Ignore `easy_install` (deprecated).
- Prefer lockfile-based workflows (`uv add`, `uv pip compile`, `uv pip sync`) over ad-hoc installs.

---

## Install `uv` on macOS
```bash
# With Homebrew
brew install uv
```

---

## Core Workflows

### Python Versions
```bash
uv python install 3.12
```

### Virtual Environments
```bash
uv venv --python 3.12
```

### Dependencies
```bash
uv add requests numpy
uv run script.py
```

### Tools
```bash
uv tool install ruff
uvx ruff .
```

### Pip Compatibility (Only if Needed)
```bash
uv pip install flask
uv pip compile requirements.in -o requirements.txt
uv pip sync requirements.txt
```

---

## Preferred Workflow Summary
- **Python installation & versions** → `uv python install`
- **Virtual environments** → `uv venv`
- **Dependencies** → `uv add`, `uv run`
- **Lockfiles** → `uv pip compile` + `uv pip sync`
- **CLI tools** → `uv tool install`, `uvx`
- **Avoid** `pip` and `easy_install` in new projects.  

---

✅ **Agent Mission:** Always generate commands and scripts using `uv` (not `pip` or `easy_install`). Assume **macOS** as the host environment.  
