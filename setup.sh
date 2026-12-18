#!/usr/bin/env bash
# Termux Pro Banner — interactive setup wizard
DIR="$(cd "$(dirname "$0")" && pwd)"
CONFIG_DIR="$HOME/.termux-pro-banner"
mkdir -p "$CONFIG_DIR"

echo "⚡ Termux Pro Banner v2 — Setup"
echo "──────────────────────────────"
printf "Your name (তোমার নাম): "; read -r NAME
[ -z "$NAME" ] && NAME="KHAN"

echo; echo "Banner style বেছে নাও:"
echo " 1) block    2) outline  3) digital  4) hacker"
echo " 5) royal    6) cyber    7) minimal  8) frame"
printf "Choice [1-8]: "; read -r C
case "$C" in 2) STYLE=outline;; 3) STYLE=digital;; 4) STYLE=hacker;; 5) STYLE=royal;; 6) STYLE=cyber;; 7) STYLE=minimal;; 8) STYLE=frame;; *) STYLE=block;; esac

echo; echo "Color theme বেছে নাও:"
echo " 1) neon   2) ocean   3) sunset   4) matrix"
printf "Choice [1-4]: "; read -r C
case "$C" in 2) THEME=ocean;; 3) THEME=sunset;; 4) THEME=matrix;; *) THEME=neon;; esac

echo; echo "Prompt style (\$ চিহ্নের জায়গা) বেছে নাও:"
echo " 1) classic  2) hacker   3) arrow    4) powerline"
echo " 5) minimal  6) neon     7) matrix   8) royal"
printf "Choice [1-8]: "; read -r C
case "$C" in 1) PROMPT=classic;; 2) PROMPT=hacker;; 3) PROMPT=arrow;; 4) PROMPT=powerline;; 5) PROMPT=minimal;; 7) PROMPT=matrix;; 8) PROMPT=royal;; *) PROMPT=neon;; esac

cat > "$CONFIG_DIR/config.sh" <<EOF
BANNER_NAME="$NAME"
BANNER_STYLE="$STYLE"
BANNER_THEME="$THEME"
BANNER_PROMPT="$PROMPT"
BANNER_ANIMATION="1"
EOF
cp "$DIR/banner.sh" "$CONFIG_DIR/banner.sh"
cp "$DIR/prompt.sh" "$CONFIG_DIR/prompt.sh"
chmod +x "$CONFIG_DIR/banner.sh"

RC="$HOME/.bashrc"; touch "$RC"
if ! grep -q "termux-pro-banner" "$RC"; then
  cat >> "$RC" <<'EOF'

# Termux Pro Banner
[ -f "$HOME/.termux-pro-banner/banner.sh" ] && bash "$HOME/.termux-pro-banner/banner.sh"
[ -f "$HOME/.termux-pro-banner/prompt.sh" ] && . "$HOME/.termux-pro-banner/prompt.sh"
EOF
fi
echo; echo "✅ Saved: name=$NAME style=$STYLE theme=$THEME prompt=$PROMPT"
echo "Restart Termux or run: source ~/.bashrc"
echo; bash "$CONFIG_DIR/banner.sh"
