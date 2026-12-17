#!/usr/bin/env bash
# Install "Compress Images" into Nautilus' Scripts menu (symlink to this repo).
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
dest="$HOME/.local/share/nautilus/scripts"
mkdir -p "$dest"
ln -sfn "$here/compress-images" "$dest/Compress Images"
echo "Installed: $dest/Compress Images -> $here/compress-images"
for t in jpegoptim pngquant notify-send exiv2; do
    command -v "$t" >/dev/null || echo "Missing: $t (sudo dnf install jpegoptim pngquant libnotify exiv2)"
done
echo "Restart Nautilus if the menu entry doesn't appear: nautilus -q"
