# DECISIONS.md — Architecture Decision Log

- [2026-12-17] PNG uses `pngquant --force --skip-if-larger --quality=65-85` — `--force` because pngquant silently refuses to overwrite earlier output (exit 15); floor 65 skips images that would visibly degrade (exit 99) instead of compressing them anyway.
- [2026-12-17] JPEG uses `jpegoptim --max=82 --strip-all --keep-icc`, then restores `Exif.Image.Orientation` with exiv2 — removes GPS/camera metadata but keeps rotation and colour profile.
- [2026-12-17] Log stderr to `~/.cache/compress-images.log` and report compressed/skipped/failed via notify-send — Nautilus scripts have no visible output, so failures were invisible.
- [2026-12-17] Install via symlink from the repo — edits in the repo take effect immediately in Nautilus.
