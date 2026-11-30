#!/bin/sh
# Remove icon-rounder and every icon it generated.
set -eu
systemctl --user disable --now icon-rounder.path 2>/dev/null || true
rm -f "$HOME/.local/bin/icon-rounder" \
      "$HOME/.config/systemd/user/icon-rounder.path" \
      "$HOME/.config/systemd/user/icon-rounder.service"
systemctl --user daemon-reload
grep -rl --include='*.svg' 'icon-rounder' "$HOME/.local/share/icons" 2>/dev/null | while read -r f; do rm -f "$f"; done
rm -f "$HOME/.cache/icon-cache.kcache"
echo "icon-rounder removed."
