#!/usr/bin/env bash
set -e
# Termux Pro Banner installer
NAME="${1:-KHAN}"
THEME="${2:-neon}"
DIR="$HOME/.termux-pro-banner"
mkdir -p "$DIR"
cp "$(dirname "$0")/banner.sh" "$DIR/banner.sh" 2>/dev/null || curl -fsSL "https://raw.githubusercontent.com/morsalinvai21313-del/termux-pro-banner/main/banner.sh" -o "$DIR/banner.sh"
chmod +x "$DIR/banner.sh"
RC="$HOME/.bashrc"
touch "$RC"
grep -q "termux-pro-banner" "$RC" || cat >> "$RC" <<EOF

# Termux Pro Banner
export BANNER_NAME="$NAME"
export BANNER_THEME="$THEME"
[ -f "\$HOME/.termux-pro-banner/banner.sh" ] && bash "\$HOME/.termux-pro-banner/banner.sh"
EOF
echo "✅ Termux Pro Banner installed for $NAME (theme: $THEME)"
echo "Restart Termux or run: source ~/.bashrc"
bash "$DIR/banner.sh" --name "$NAME" --theme "$THEME"
