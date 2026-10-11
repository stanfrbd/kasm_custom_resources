#!/usr/bin/env bash
set -ex
ARCH=$(arch | sed 's/aarch64/arm64/g' | sed 's/x86_64/x64/g')

wget -q https://update.code.visualstudio.com/latest/linux-deb-${ARCH}/stable -O vs_code.deb
dpkg -i vs_code.deb
DESKTOP_FILE=/usr/share/applications/com.microsoft.VSCode.desktop
sed -i 's#/usr/share/code/code#/usr/share/code/code --no-sandbox##' "$DESKTOP_FILE"
cp "$DESKTOP_FILE" "$HOME/Desktop/code.desktop"
chmod +x "$HOME/Desktop/code.desktop"
chown 1000:1000 "$HOME/Desktop/code.desktop"
rm vs_code.deb
