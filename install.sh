#!/bin/sh
# Install icon-rounder for the current user (no root needed).
set -eu
cd "$(dirname "$0")"
for cmd in python3 magick rsvg-convert; do
    command -v "$cmd" >/dev/null || { echo "Missing dependency: $cmd" >&2; exit 1; }
done
install -Dm755 icon-rounder "$HOME/.local/bin/icon-rounder"
install -Dm644 systemd/icon-rounder.path "$HOME/.config/systemd/user/icon-rounder.path"
install -Dm644 systemd/icon-rounder.service "$HOME/.config/systemd/user/icon-rounder.service"
systemctl --user daemon-reload
systemctl --user enable --now icon-rounder.path
"$HOME/.local/bin/icon-rounder"
echo "Done. Log out and back in (or restart your panel) to see the new icons."
