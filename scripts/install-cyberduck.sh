#!/bin/bash

set -e

VERSION="7.10.2"
URL="https://update.cyberduck.io/Cyberduck-${VERSION}.zip"

echo "⬇️ Downloading Cyberduck $VERSION..."
curl -L $URL -o Cyberduck.zip

echo "📦 Extracting..."
unzip -o Cyberduck.zip

echo "📂 Installing..."
mv -f Cyberduck.app /Applications/

echo "🧹 Cleaning..."
rm -rf Cyberduck.zip Cyberduck.app

echo "✅ Cyberduck $VERSION installed!"