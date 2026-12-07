#!/bin/bash
# Install Splash (https://github.com/incoai/splash) via Homebrew
set -e
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/config.sh"

echo "=== Installing splash ==="

if command -v splash &>/dev/null; then
    echo "Splash already installed: $(splash --version)"
else
    echo "Installing Splash via brew..."
    brew install incoai/tap/splash
fi

echo "=== splash installed ==="
