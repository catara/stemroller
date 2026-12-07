#!/bin/bash
# ==============================================================================
# StemRoller macOS Setup & Build Script
# Authors: catara & gemini
# Purpose: Automate dependency installation, third-party binary retrieval, and
#          macOS Electron packaging for the CLI-enabled StemRoller fork.
# ==============================================================================

# Exit immediately if any command exits with a non-zero status
set -e

echo "=== [1/5] Checking Environment Prerequisites ==="
# Verify Homebrew is installed (used to install Node.js/npm if missing)
if ! command -v brew &> /dev/null; then
    echo "Warning: Homebrew is not installed. Ensure Node.js/npm is installed manually."
else
    # Install Node.js (which includes npm) if not already present
    if ! command -v npm &> /dev/null; then
        echo "Installing Node.js via Homebrew..."
        brew install node
    else
        echo "Node.js & npm detected ($(npm -v))."
    fi
fi

echo "=== [2/5] Installing Project Node Dependencies ==="
# Install devDependencies and runtime packages defined in package.json
npm i -D

echo "=== [3/5] Downloading Third-Party Audio Binaries ==="
# Fetches required macOS binaries (Demucs, FFmpeg, yt-dlp) into mac-extra-files/
npm run download-third-party-apps

echo "=== [4/5] Building Svelte Frontend & Packaging macOS App ==="
# Compiles the SvelteKit static frontend and packages the Electron app via electron-builder
npm run build:mac

echo "=== [5/5] Post-Build Gatekeeper Bypass (Optional) ==="
# Local builds without an Apple Developer ID certificate trigger macOS Gatekeeper.
# Clearing extended quarantine attributes allows immediate local execution.
APP_PATH="dist/mac/StemRoller.app"
if [ -d "$APP_PATH" ]; then
    echo "Clearing quarantine attributes on $APP_PATH..."
    xattr -cr "$APP_PATH"
    echo "Build complete! App is ready at: $APP_PATH"
else
    echo "Build finished. Check the dist/ directory for output artifacts."
fi
