#!/usr/bin/env bash
set -e
rm -rf "$HOME/.termux-pro-banner"
if [ -f "$HOME/.bashrc" ]; then
  grep -v "termux-pro-banner" "$HOME/.bashrc" | grep -v "BANNER_NAME" | grep -v "BANNER_THEME" > "$HOME/.bashrc.tmp" || true
  mv "$HOME/.bashrc.tmp" "$HOME/.bashrc"
fi
echo "✅ Termux Pro Banner removed. Restart Termux."
