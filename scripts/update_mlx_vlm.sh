#!/bin/bash
# Update mlx_vlm to latest release
set -e
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/config.sh"

VENV_DIR="$VENVS_DIR/mlx_vlm"
if [ ! -d "$VENV_DIR" ]; then
    echo "Error: mlx_vlm venv not found. Run install_mlx_vlm.sh first."
    exit 1
fi

echo "=== Updating mlx_vlm ==="
source "$VENV_DIR/bin/activate"
uv pip install --upgrade mlx-vlm
echo "=== mlx_vlm updated ==="
