#!/bin/bash

BASE_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$BASE_DIR" || exit 1

GH="https://github.com"
DMG_PATH="/rA9stuff/LeetDown/releases/download/2.2/LeetDown_2.2_REV_A.dmg"

echo "=========================================="
echo "     Installing Experimental Features     "
echo "=========================================="
echo "WARNING: Experimental tools are archived or"
echo "unmaintained and may not work properly."
echo ""

if [ -d "LeetDown.app" ]; then
    echo "LeetDown.app is already installed!"
    exit 0
fi

echo "Downloading LeetDown 2.2 REV A..."
hdiutil detach /Volumes/LeetDown* -force 2>/dev/null
rm -f LeetDown.dmg

if curl -fL -A "Mozilla/5.0" "${GH}${DMG_PATH}" -o LeetDown.dmg; then
    xattr -cr LeetDown.dmg
    MOUNT_DIR=$(hdiutil attach -nobrowse -noverify -noautoopen LeetDown.dmg | grep "/Volumes/" | sed 's/.*\(\/Volumes\/.*\)/\1/')

    if [ -n "$MOUNT_DIR" ] && [ -d "$MOUNT_DIR/LeetDown.app" ]; then
        ditto "$MOUNT_DIR/LeetDown.app" "$BASE_DIR/LeetDown.app"
        xattr -cr "$BASE_DIR/LeetDown.app"
        codesign --force --deep --sign - "$BASE_DIR/LeetDown.app" 2>/dev/null
        hdiutil detach "$MOUNT_DIR" -force -quiet
        rm -f LeetDown.dmg
        echo "LeetDown.app installed successfully!"
    else
        echo "Failed to mount LeetDown.dmg automatically."
        echo "Download manually from the rA9stuff LeetDown releases page."
    fi
else
    rm -f LeetDown.dmg
    echo "Download failed. Check your internet connection or download manually from the rA9stuff LeetDown releases page."
fi

