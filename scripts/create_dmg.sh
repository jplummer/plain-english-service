#!/bin/bash
#
# create_dmg.sh
# Creates a DMG file for distributing PlainEnglishService
#
# Usage: ./create_dmg.sh [version]
# Example: ./create_dmg.sh 1.0.0
#

set -e

# Get version from argument or use default
VERSION=${1:-"1.0.0"}
APP_NAME="PlainEnglishService"
DMG_NAME="${APP_NAME}-${VERSION}.dmg"
BUILD_DIR="build"
DMG_TEMP_DIR="${BUILD_DIR}/dmg_temp"
APP_PATH="${BUILD_DIR}/Release/${APP_NAME}.app"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_DIR="$(dirname "$SCRIPT_DIR")"

echo "Creating DMG for ${APP_NAME} version ${VERSION}"
echo "=========================================="

# Change to project directory
cd "$PROJECT_DIR"

# Clean previous builds
echo "Cleaning previous builds..."
rm -rf "$BUILD_DIR"
mkdir -p "$BUILD_DIR"

# Build the app using xcodebuild
echo "Building ${APP_NAME}..."
xcodebuild -project PlainEnglishService.xcodeproj \
    -scheme PlainEnglishService \
    -configuration Release \
    -derivedDataPath "$BUILD_DIR" \
    clean build

# Check if app was built successfully
if [ ! -d "$APP_PATH" ]; then
    echo "Error: App not found at ${APP_PATH}"
    echo "Build may have failed. Check the output above."
    exit 1
fi

echo "Build successful!"

# Create DMG temp directory
echo "Preparing DMG contents..."
rm -rf "$DMG_TEMP_DIR"
mkdir -p "$DMG_TEMP_DIR"

# Copy app to temp directory
cp -R "$APP_PATH" "$DMG_TEMP_DIR/"

# Create Applications symlink
ln -s /Applications "$DMG_TEMP_DIR/Applications"

# Create README for DMG (optional)
cat > "$DMG_TEMP_DIR/README.txt" << EOF
Plain English Service ${VERSION}

Installation:
1. Drag PlainEnglishService.app to the Applications folder
2. The service will be automatically registered with macOS
3. Select text in any app, right-click, and choose "Find Uncommon Words"

For more information, visit:
https://github.com/jplummer/plain-english-service
EOF

# Remove old DMG if it exists
if [ -f "$DMG_NAME" ]; then
    echo "Removing old DMG..."
    rm "$DMG_NAME"
fi

# Create DMG
echo "Creating DMG: ${DMG_NAME}..."
hdiutil create -volname "${APP_NAME}" \
    -srcfolder "$DMG_TEMP_DIR" \
    -ov -format UDZO \
    "$DMG_NAME"

# Clean up temp directory
rm -rf "$DMG_TEMP_DIR"

echo ""
echo "✅ DMG created successfully: ${DMG_NAME}"
echo ""
echo "Next steps:"
echo "1. Code sign the DMG (if you have a Developer ID):"
echo "   codesign --sign \"Developer ID Application: Your Name\" \"${DMG_NAME}\""
echo ""
echo "2. Notarize with Apple (required for macOS Catalina+):"
echo "   xcrun notarytool submit \"${DMG_NAME}\" --keychain-profile \"AC_PASSWORD\" --wait"
echo ""
echo "3. Staple the notarization ticket:"
echo "   xcrun stapler staple \"${DMG_NAME}\""

