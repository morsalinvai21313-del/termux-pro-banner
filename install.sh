#!/usr/bin/env bash
set -e
# Termux Pro Banner installer v2
#   bash install.sh                 -> interactive setup (name/style/theme/prompt)
#   bash install.sh NAME THEME      -> quick install
DIR="$(cd "$(dirname "$0")" && pwd)"
if [ $# -eq 0 ] && [ -t 0 ]; then
  bash "$DIR/setup.sh"; exit 0
fi
NAME="${1:-KHAN}"; THEME="${2:-neon}"; STYLE="${3:-block}"; PROMPT="${4:-neon}"
CONFIG_DIR="$HOME/.termux-pro-banner"; mkdir -p "$CONFIG_DIR"
cp "$DIR/banner.sh" "$CONFIG_DIR/banner.sh"
cp "$DIR/prompt.sh" "$CONFIG_DIR/prompt.sh"
chmod +x "$CONFIG_DIR/banner.sh"
cat > "$CONFIG_DIR/config.sh" <<EOF
BANNER_NAME="$NAME"
BANNER_STYLE="$STYLE"
BANNER_THEME="$THEME"
BANNER_PROMPT="$PROMPT"
BANNER_ANIMATION="1"
EOF
RC="$HOME/.bashrc"; touch "$RC"
if ! grep -q "termux-pro-banner" "$RC"; then
  cat >> "$RC" <<'EOF'

# Termux Pro Banner
[ -f "$HOME/.termux-pro-banner/banner.sh" ] && bash "$HOME/.termux-pro-banner/banner.sh"
[ -f "$HOME/.termux-pro-banner/prompt.sh" ] && . "$HOME/.termux-pro-banner/prompt.sh"
EOF
fi
echo "✅ Termux Pro Banner v2 installed for $NAME (style: $STYLE, theme: $THEME, prompt: $PROMPT)"
echo "Restart Termux or run: source ~/.bashrc"
bash "$CONFIG_DIR/banner.sh"
