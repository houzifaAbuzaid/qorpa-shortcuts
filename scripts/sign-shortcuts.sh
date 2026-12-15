#!/bin/sh
# Signs every source/*.plist for public import and writes dist/<name>.shortcut.
# Needs macOS with the Shortcuts app; Apple signs on its server (network).
set -eu
cd "$(dirname "$0")/.."
mkdir -p dist
for src in source/*.plist; do
  name=$(basename "$src" .plist)
  tmp=$(mktemp -t "$name").shortcut
  plutil -convert binary1 -o "$tmp" "$src"
  shortcuts sign --mode anyone --input "$tmp" --output "dist/$name.shortcut"
  rm -f "$tmp"
  echo "signed dist/$name.shortcut  sha256 $(shasum -a 256 "dist/$name.shortcut" | cut -d' ' -f1)"
done
