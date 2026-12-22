#!/bin/zsh
set -euo pipefail
cd "$(dirname "$0")/.."

APP=.build/Myanglish.app
DEST="$HOME/Library/Input Methods"

swift build -c release --product MyanglishIME

rm -rf "$APP"
mkdir -p "$APP/Contents/MacOS" "$APP/Contents/Resources"
cp .build/release/MyanglishIME "$APP/Contents/MacOS/"
cp IME/Info.plist "$APP/Contents/"
cp IME/icon.tiff "$APP/Contents/Resources/"
cp data/myWord-LICENSE.txt "$APP/Contents/Resources/"
codesign --force --sign - "$APP"

pkill -x MyanglishIME || true
mkdir -p "$DEST"
rm -rf "$DEST/Myanglish.app"
cp -R "$APP" "$DEST/"
swift scripts/register.swift "$DEST/Myanglish.app"

echo "Installed to $DEST/Myanglish.app"
