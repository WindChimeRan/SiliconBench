#!/bin/bash
# Update Splash to latest release
set -e
echo "=== Updating splash ==="
brew upgrade incoai/tap/splash || echo "Splash already up to date"
echo "=== splash updated ==="
