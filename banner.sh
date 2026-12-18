#!/usr/bin/env bash
# Termux Pro Banner v1.0.0
# Animated professional startup banner for Termux / Linux terminals.
# Usage: banner.sh [--name NAME] [--theme neon|ocean|sunset|matrix] [--no-animation]

NAME="${BANNER_NAME:-KHAN}"
THEME="${BANNER_THEME:-neon}"
ANIMATE=1
while [ $# -gt 0 ]; do
  case "$1" in
    --name) NAME="$2"; shift 2;;
    --theme) THEME="$2"; shift 2;;
    --no-animation) ANIMATE=0; shift;;
    -h|--help) echo "Usage: $0 [--name NAME] [--theme neon|ocean|sunset|matrix] [--no-animation]"; exit 0;;
    *) echo "Unknown option: $1" >&2; exit 1;;
  esac
done

case "$THEME" in
  neon)   COLORS=(196 202 208 214 220 226 190 154 118 82 46 51 45 39 33 99 135 171 207) ;;
  ocean)  COLORS=(17 18 19 20 21 27 33 39 45 51 50 49 48 47 46) ;;
  sunset) COLORS=(52 88 124 160 196 202 208 214 220 226) ;;
  matrix) COLORS=(22 28 34 40 46 82 118 154 190) ;;
  *) echo "Unknown theme: $THEME (use neon, ocean, sunset or matrix)" >&2; exit 1;;
esac

gradient_line() {
  local text="$1" i=0 ch
  while IFS= read -r -n1 ch; do
    [ -z "$ch" ] && continue
    printf '\033[38;5;%sm%s' "${COLORS[$((i % ${#COLORS[@]}))]}" "$ch"
    i=$((i+1))
  done <<EOF
$text
EOF
  printf '\033[0m\n'
}

typewriter() {
  local text="$1" i
  if [ "$ANIMATE" -eq 1 ] && [ -t 1 ]; then
    for ((i=0;i<${#text};i++)); do printf '%s' "${text:i:1}"; sleep 0.015; done; printf '\n'
  else printf '%s\n' "$text"; fi
}

spinner() {
  [ "$ANIMATE" -eq 1 ] && [ -t 1 ] || return 0
  local frames='⠋⠙⠹⠸⠼⠴⠦⠧⠇⠏' i
  for i in $(seq 1 12); do
    printf '\r\033[38;5;51m%s\033[0m Loading secure shell...' "${frames:i%10:1}"; sleep 0.05
  done
  printf '\r\033[K'
}

clear 2>/dev/null || true
spinner
gradient_line '████████╗███████╗██████╗ ███╗   ███╗██╗   ██╗██╗  ██╗'
gradient_line '╚══██╔══╝██╔════╝██╔══██╗████╗ ████║██║   ██║╚██╗██╔╝'
gradient_line '   ██║   █████╗  ██████╔╝██╔████╔██║██║   ██║ ╚███╔╝ '
gradient_line '   ██║   ██╔══╝  ██╔══██╗██║╚██╔╝██║██║   ██║ ██╔██╗ '
gradient_line '   ██║   ███████╗██║  ██║██║ ╚═╝ ██║╚██████╔╝██╔╝ ██╗'
gradient_line '   ╚═╝   ╚══════╝╚═╝  ╚═╝╚═╝     ╚═╝ ╚═════╝ ╚═╝  ╚═╝'
gradient_line '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
printf '\033[1;38;5;51m  ⚡ TERMUX PRO\033[0m  \033[38;5;244m|  Professional Animated Banner\033[0m\n'
typewriter "  Welcome back, ${NAME}! Your terminal is ready."
printf '\033[38;5;244m  ────────────────────────────────────────────────────\033[0m\n'
printf '  \033[38;5;82m●\033[0m User    : %s\n' "$(whoami 2>/dev/null || echo user)"
printf '  \033[38;5;82m●\033[0m Host    : %s\n' "$(hostname 2>/dev/null || echo localhost)"
printf '  \033[38;5;82m●\033[0m Date    : %s\n' "$(date '+%A, %d %B %Y  %I:%M %p')"
printf '  \033[38;5;82m●\033[0m Shell   : %s\n' "${SHELL:-bash}"
printf '  \033[38;5;82m●\033[0m Theme   : %s\n' "$THEME"
gradient_line '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
printf '\033[3;38;5;220m  "Code. Learn. Build. Repeat."\033[0m\n\n'
