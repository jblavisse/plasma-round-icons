#!/bin/sh
# Remove plasma-round-icons and every icon it generated.
set -eu
systemctl --user disable --now plasma-round-icons.path 2>/dev/null || true
rm -f "$HOME/.local/bin/plasma-round-icons" \
      "$HOME/.config/systemd/user/plasma-round-icons.path" \
      "$HOME/.config/systemd/user/plasma-round-icons.service"
systemctl --user daemon-reload
grep -rl --include='*.svg' 'plasma-round-icons' "$HOME/.local/share/icons" 2>/dev/null | while read -r f; do rm -f "$f"; done
rm -f "$HOME/.cache/icon-cache.kcache"
echo "plasma-round-icons removed."
