# AGENTS.md — nautilus-compress-images

## Overview
GNOME Nautilus (Files) right-click script "Compress Images": compresses selected
JPEG/PNG files to `<name>-compressed.<ext>`. Bash; uses jpegoptim, pngquant,
exiv2, notify-send (Fedora: `jpegoptim pngquant libnotify exiv2`).

## Cold start
- Read `HANDOFF.md` (if present), `TASKS.md` and `DECISIONS.md` before exploring or editing.

## State sync
- Verify (see below) before committing.
- Keep `TASKS.md`, `DECISIONS.md`, `README.md` and `HANDOFF.md` current.
- Keep this file strictly under 60 lines.

## Layout
- `compress-images` — the script (source of truth).
- `install.sh` — symlinks it to `~/.local/share/nautilus/scripts/Compress Images`.

## Coding standards
- Bash, `#!/usr/bin/env bash`; quote every path (filenames have spaces).
- Nautilus runs scripts with no terminal: never rely on stdout/stderr being seen.
  Errors go to `~/.cache/compress-images.log`; results go to `notify-send`.
- Set PATH explicitly in the script; Nautilus' environment is minimal.
- Never overwrite or modify the original image; only write `-compressed` files.
- Prefer skipping an image over producing a visibly degraded one.

## Verify
- `bash -n compress-images`
- Test in a minimal env on temp copies, e.g.:
  `env -i HOME=$HOME DISPLAY=$DISPLAY DBUS_SESSION_BUS_ADDRESS=$DBUS_SESSION_BUS_ADDRESS ./compress-images /tmp/x/a.png /tmp/x/b.jpg`
  then check output files and the log. Cover: existing output (overwrite),
  hard-to-quantize PNG (skipped), rotated JPEG (orientation kept, GPS gone).

## Git
- Small, atomic commits after verified changes.
- Always `git push` to `origin` (main) without asking.
