This is a repo for hacking on the Qwen image editing model. 

Original source: https://github.com/ivanfioravanti/qwen-image-mps 

## Quick Start

Generate images using the convenience script:

```bash
# Fast generation (8 steps)
./run_qwen.sh "A orange cat using chainsaw drawn in the style of a newspaper cartoon from the 80s" --fast

# Ultra-fast generation (4 steps) 
./run_qwen.sh "Your prompt here" --ultra-fast

# Normal generation (50 steps)
./run_qwen.sh "Your prompt here"
```

Images are saved to `temp/output/`

## Setup

The setup uses `uv` for Python environment management. See `docs/uv.md` for detailed instructions.

```bash
# Create virtual environment and install
cd temp
uv venv --python 3.12
uv pip install qwen-image-mps

# Run directly
uv run qwen-image-mps generate -p "your prompt" --fast
```

## Documentation

The `docs/` directory contains Claude debugging prompts and development guidelines:

- `docs/uv.md` - Python environment setup with uv
- `docs/commit.mdc` - Commit message conventions  
- `docs/more-stuff-for-claude.md` - Development philosophy and process
- `docs/effective-code.md` - Additional coding guidelines

