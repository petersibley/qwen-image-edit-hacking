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
uv python list  # Check available versions
```

### Virtual Environments
```bash
# Create virtual environment in current directory
uv venv --python 3.12

# Create virtual environment in specific directory
cd temp && uv venv --python 3.12
```

### Dependencies
```bash
uv add requests numpy
uv run script.py
```

### Installing External Packages (Recommended Pattern)
```bash
# For external packages like ML models, use uv pip install
# This works with the virtual environment created by uv venv
uv pip install package-name

# Run commands in the environment
uv run command-name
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

## Practical Example: ML Model Setup
Based on successful setup of qwen-image-mps:

```bash
# 1. Create working directory and virtual environment
mkdir temp && cd temp
uv venv --python 3.12

# 2. Install external ML package
uv pip install qwen-image-mps

# 3. Run the tool
uv run qwen-image-mps generate -p "your prompt" --fast

# 4. Check Python versions if needed
uv python list
```

## Agent Workflow Pattern
When setting up Python projects:

1. **Always check** if uv is available: `uv --version`
2. **Create virtual environment** in appropriate directory: `uv venv --python 3.12`
3. **Install packages** with `uv pip install` for external tools
4. **Run commands** with `uv run` to use the virtual environment
5. **Use TodoWrite** to track multi-step setup processes

---

✅ **Agent Mission:** Always generate commands and scripts using `uv` (not `pip` or `easy_install`). Assume **macOS** as the host environment. For ML models and external tools, use the pattern: `uv venv` → `uv pip install` → `uv run`.  
