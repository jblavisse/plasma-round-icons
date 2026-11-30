#!/bin/sh
# Install plasma-round-icons for the current user (no root needed).
set -eu
cd "$(dirname "$0")"
for cmd in python3 magick rsvg-convert; do
    command -v "$cmd" >/dev/null || { echo "Missing dependency: $cmd" >&2; exit 1; }
done
install -Dm755 plasma-round-icons "$HOME/.local/bin/plasma-round-icons"
install -Dm644 systemd/plasma-round-icons.path "$HOME/.config/systemd/user/plasma-round-icons.path"
install -Dm644 systemd/plasma-round-icons.service "$HOME/.config/systemd/user/plasma-round-icons.service"
systemctl --user daemon-reload
systemctl --user enable --now plasma-round-icons.path
"$HOME/.local/bin/plasma-round-icons"
echo "Done. Log out and back in (or restart your panel) to see the new icons."
