#!/bin/bash
# Script to run Qwen image generation commands from repository root
# Usage: ./run_qwen.sh "your prompt here" [--fast|--ultra-fast]
# 
# This script navigates to the temp/ directory where the uv virtual environment
# is located and runs the qwen-image-mps command. Images are saved to temp/output/

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
TEMP_DIR="$SCRIPT_DIR/temp"

if [ $# -eq 0 ]; then
    echo "Usage: $0 \"your prompt here\" [--fast|--ultra-fast]"
    echo "Example: $0 \"A cat playing guitar\" --fast"
    echo ""
    echo "Images will be saved to: temp/output/"
    exit 1
fi

if [ ! -d "$TEMP_DIR" ]; then
    echo "Error: temp/ directory not found. Please run setup first."
    exit 1
fi

PROMPT="$1"
shift
EXTRA_ARGS="$@"

echo "Generating image with prompt: $PROMPT"
echo "Extra arguments: $EXTRA_ARGS"
echo "Working directory: $TEMP_DIR"
echo ""

cd "$TEMP_DIR" && uv run qwen-image-mps generate -p "$PROMPT" $EXTRA_ARGS