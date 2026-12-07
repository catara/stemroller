#!/bin/bash
# ==============================================================================
# StemRoller macOS Setup & Build Script
# Authors: catara & gemini
# Purpose: Automate dependency installation, third-party binary verification, and
#          macOS Electron packaging for the CLI-enabled StemRoller fork.
# ==============================================================================

set -e

echo "=== [1/5] Checking Environment Prerequisites ==="
if ! command -v brew &> /dev/null; then
    echo "Warning: Homebrew is not installed. Ensure Node.js/npm and ffmpeg are installed manually."
else
    if ! command -v npm &> /dev/null; then
        echo "Installing Node.js via Homebrew..."
        brew install node
    else
        echo "Node.js & npm detected ($(npm -v))."
    fi
    if ! command -v ffmpeg &> /dev/null; then
        echo "Installing FFmpeg via Homebrew..."
        brew install ffmpeg
    else
        echo "FFmpeg detected ($(ffmpeg -version | head -n 1))."
    fi
fi

echo "=== [2/5] Installing Project Node Dependencies ==="
npm i -D

echo "=== [3/5] Checking Third-Party Audio Binaries ==="
if [ -f "mac-extra-files/ThirdPartyApps/demucs-cxfreeze/demucs-cxfreeze" ] && [ -f "mac-extra-files/ThirdPartyApps/ffmpeg/bin/ffmpeg" ] && [ -f "mac-extra-files/ThirdPartyApps/yt-dlp/yt-dlp" ] && [ -f "mac-extra-files/ThirdPartyApps/deno/deno" ]; then
    echo "Third-party binaries (Demucs, FFmpeg, yt-dlp, Deno) already extracted and ready."
else
    echo "Downloading and extracting missing third-party binaries..."
    npm run download-third-party-apps
fi

echo "=== [4/5] Building Svelte Frontend & Packaging macOS App ==="
npm run build:mac

echo "=== [5/5] Post-Build Gatekeeper Bypass ==="
APP_PATH="dist/mac/StemRoller.app"
if [ -d "$APP_PATH" ]; then
    echo "Clearing quarantine attributes on $APP_PATH..."
    xattr -cr "$APP_PATH"
    echo "Build complete! App is ready at: $APP_PATH"
else
    echo "Build finished. Check the dist/ directory for output artifacts."
fi
