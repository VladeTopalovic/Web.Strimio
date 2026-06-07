#!/bin/bash
# Run this on a Linux machine (or WSL) to build the IPK
# Requirements: tar, gzip, ar

set -e

APP_ID="com.stremio.webos"
VERSION="1.0.0"
IPK_NAME="${APP_ID}_${VERSION}_all.ipk"
BUILD_DIR="./ipk-build"
SOURCE_DIR="./ipk-source"

echo "Building $IPK_NAME..."

# Clean and prepare build dir
rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR"

# Create data.tar.gz (the app files)
cd "$SOURCE_DIR"
tar -czf "../$BUILD_DIR/data.tar.gz" .
cd ..

# Create control.tar.gz
cd "$SOURCE_DIR/CONTROL"
tar -czf "../../$BUILD_DIR/control.tar.gz" .
cd ../..

# Create debian-binary
echo "2.0" > "$BUILD_DIR/debian-binary"

# Assemble IPK using ar
cd "$BUILD_DIR"
ar -r "../webosbrew/$IPK_NAME" debian-binary control.tar.gz data.tar.gz
cd ..

# Calculate SHA256 hash
HASH=$(sha256sum "webosbrew/$IPK_NAME" | awk '{print $1}')
echo ""
echo "IPK built: webosbrew/$IPK_NAME"
echo "SHA256: $HASH"
echo ""
echo "Update apps.json and manifest.json with:"
echo "  \"sha256\": \"$HASH\""
echo ""
echo "Then push to GitHub and your repo URL will be:"
echo "  https://raw.githubusercontent.com/YOUR_GITHUB_USER/stremio-webos/main/webosbrew/apps.json"
