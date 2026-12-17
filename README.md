# nautilus-compress-images

Right-click → **Scripts → Compress Images** in GNOME Files (Nautilus) to compress the
selected JPEG and PNG images. Each image is written next to the original as
`<name>-compressed.<ext>`; originals are never modified.

## What it does
- **JPEG:** `jpegoptim --max=82` (quality 82, visually near-lossless). Strips metadata
  (GPS, camera info) but keeps the colour profile and the rotation tag.
- **PNG:** `pngquant --quality=65-85` (lossy 256-colour palette). Images that can't reach
  quality 65, or wouldn't get smaller, are **skipped** rather than visibly degraded.
- Shows a notification with how many images were compressed, skipped or failed.
- Errors are logged to `~/.cache/compress-images.log`.

## Install (Fedora)
```bash
sudo dnf install jpegoptim pngquant libnotify exiv2
./install.sh
nautilus -q   # only if the menu entry doesn't appear
```
`install.sh` symlinks `compress-images` into `~/.local/share/nautilus/scripts/`.
On other distros install the same tools with your package manager.

## Development
See `AGENTS.md` (rules and verification), `TASKS.md`, `DECISIONS.md` and `HANDOFF.md`.

## License
GPL-3.0-or-later — see `LICENSE`.
