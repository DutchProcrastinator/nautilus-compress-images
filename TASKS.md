# TASKS.md — Project State & Continuity Tracker

## Current Focus
- Working "Compress Images" Nautilus script, installed via symlink.

## Immediate Next Steps
1. Use it on real photos/screenshots for a while; tune `--max=82` / `--quality=65-85` if results look off.
2. Consider WebP/HEIC support (e.g. `cwebp`) if needed.
3. Consider an option to replace originals (behind a confirmation) instead of writing `-compressed` copies.

## Active Bugs / Blockers
- None.

## Recently Completed
- [2026-12-17] Fixed silent failures (pngquant overwrite refusal, quality-floor skips), added logging, notifications, orientation preservation.
- [2026-12-17] Initialized project scaffold and repository.
