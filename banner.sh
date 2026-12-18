#!/usr/bin/env bash
# Termux Pro Banner v2.0.0 — custom name, 8 banner styles, 8 prompt styles, 4 themes
# Usage: banner.sh [--name NAME] [--style STYLE] [--theme THEME] [--prompt STYLE] [--no-animation] [--list]

CONFIG_DIR="$HOME/.termux-pro-banner"
[ -f "$CONFIG_DIR/config.sh" ] && . "$CONFIG_DIR/config.sh"
NAME="${BANNER_NAME:-KHAN}"
STYLE="${BANNER_STYLE:-block}"
THEME="${BANNER_THEME:-neon}"
PROMPT_STYLE="${BANNER_PROMPT:-neon}"
ANIMATE="${BANNER_ANIMATION:-1}"

while [ $# -gt 0 ]; do
  case "$1" in
    --name) NAME="$2"; shift 2;;
    --style) STYLE="$2"; shift 2;;
    --theme) THEME="$2"; shift 2;;
    --prompt) PROMPT_STYLE="$2"; shift 2;;
    --no-animation) ANIMATE=0; shift;;
    --list)
      echo "Banner styles : block outline digital hacker royal cyber minimal frame"
      echo "Prompt styles : classic hacker arrow powerline minimal neon matrix royal"
      echo "Themes        : neon ocean sunset matrix"
      exit 0;;
    -h|--help) echo "Usage: $0 [--name NAME] [--style STYLE] [--theme THEME] [--prompt STYLE] [--no-animation] [--list]"; exit 0;;
    *) echo "Unknown option: $1" >&2; exit 1;;
  esac
done

case "$THEME" in
  neon)   COLORS=(196 202 208 214 220 226 190 154 118 82 46 51 45 39 33 99 135 171 207) ;;
  ocean)  COLORS=(17 18 19 20 21 27 33 39 45 51 50 49 48 47 46) ;;
  sunset) COLORS=(52 88 124 160 196 202 208 214 220 226) ;;
  matrix) COLORS=(22 28 34 40 46 82 118 154 190) ;;
  *) echo "Unknown theme: $THEME" >&2; exit 1;;
esac

declare -A GLYPH
  GLYPH['A0']='  █  '
  GLYPH['A1']=' █ █ '
  GLYPH['A2']='█████'
  GLYPH['A3']='█   █'
  GLYPH['A4']='█   █'
  GLYPH['B0']='████ '
  GLYPH['B1']='█   █'
  GLYPH['B2']='████ '
  GLYPH['B3']='█   █'
  GLYPH['B4']='████ '
  GLYPH['C0']=' ████'
  GLYPH['C1']='█    '
  GLYPH['C2']='█    '
  GLYPH['C3']='█    '
  GLYPH['C4']=' ████'
  GLYPH['D0']='████ '
  GLYPH['D1']='█   █'
  GLYPH['D2']='█   █'
  GLYPH['D3']='█   █'
  GLYPH['D4']='████ '
  GLYPH['E0']='█████'
  GLYPH['E1']='█    '
  GLYPH['E2']='████ '
  GLYPH['E3']='█    '
  GLYPH['E4']='█████'
  GLYPH['F0']='█████'
  GLYPH['F1']='█    '
  GLYPH['F2']='████ '
  GLYPH['F3']='█    '
  GLYPH['F4']='█    '
  GLYPH['G0']=' ████'
  GLYPH['G1']='█    '
  GLYPH['G2']='█  ██'
  GLYPH['G3']='█   █'
  GLYPH['G4']=' ███ '
  GLYPH['H0']='█   █'
  GLYPH['H1']='█   █'
  GLYPH['H2']='█████'
  GLYPH['H3']='█   █'
  GLYPH['H4']='█   █'
  GLYPH['I0']='█████'
  GLYPH['I1']='  █  '
  GLYPH['I2']='  █  '
  GLYPH['I3']='  █  '
  GLYPH['I4']='█████'
  GLYPH['J0']='  ███'
  GLYPH['J1']='    █'
  GLYPH['J2']='    █'
  GLYPH['J3']='█   █'
  GLYPH['J4']=' ███ '
  GLYPH['K0']='█   █'
  GLYPH['K1']='█  █ '
  GLYPH['K2']='███  '
  GLYPH['K3']='█  █ '
  GLYPH['K4']='█   █'
  GLYPH['L0']='█    '
  GLYPH['L1']='█    '
  GLYPH['L2']='█    '
  GLYPH['L3']='█    '
  GLYPH['L4']='█████'
  GLYPH['M0']='█   █'
  GLYPH['M1']='██ ██'
  GLYPH['M2']='█ █ █'
  GLYPH['M3']='█   █'
  GLYPH['M4']='█   █'
  GLYPH['N0']='█   █'
  GLYPH['N1']='██  █'
  GLYPH['N2']='█ █ █'
  GLYPH['N3']='█  ██'
  GLYPH['N4']='█   █'
  GLYPH['O0']=' ███ '
  GLYPH['O1']='█   █'
  GLYPH['O2']='█   █'
  GLYPH['O3']='█   █'
  GLYPH['O4']=' ███ '
  GLYPH['P0']='████ '
  GLYPH['P1']='█   █'
  GLYPH['P2']='████ '
  GLYPH['P3']='█    '
  GLYPH['P4']='█    '
  GLYPH['Q0']=' ███ '
  GLYPH['Q1']='█   █'
  GLYPH['Q2']='█   █'
  GLYPH['Q3']='█  █ '
  GLYPH['Q4']=' ██ █'
  GLYPH['R0']='████ '
  GLYPH['R1']='█   █'
  GLYPH['R2']='████ '
  GLYPH['R3']='█  █ '
  GLYPH['R4']='█   █'
  GLYPH['S0']=' ████'
  GLYPH['S1']='█    '
  GLYPH['S2']=' ███ '
  GLYPH['S3']='    █'
  GLYPH['S4']='████ '
  GLYPH['T0']='█████'
  GLYPH['T1']='  █  '
  GLYPH['T2']='  █  '
  GLYPH['T3']='  █  '
  GLYPH['T4']='  █  '
  GLYPH['U0']='█   █'
  GLYPH['U1']='█   █'
  GLYPH['U2']='█   █'
  GLYPH['U3']='█   █'
  GLYPH['U4']=' ███ '
  GLYPH['V0']='█   █'
  GLYPH['V1']='█   █'
  GLYPH['V2']='█   █'
  GLYPH['V3']=' █ █ '
  GLYPH['V4']='  █  '
  GLYPH['W0']='█   █'
  GLYPH['W1']='█   █'
  GLYPH['W2']='█ █ █'
  GLYPH['W3']='██ ██'
  GLYPH['W4']='█   █'
  GLYPH['X0']='█   █'
  GLYPH['X1']=' █ █ '
  GLYPH['X2']='  █  '
  GLYPH['X3']=' █ █ '
  GLYPH['X4']='█   █'
  GLYPH['Y0']='█   █'
  GLYPH['Y1']=' █ █ '
  GLYPH['Y2']='  █  '
  GLYPH['Y3']='  █  '
  GLYPH['Y4']='  █  '
  GLYPH['Z0']='█████'
  GLYPH['Z1']='   █ '
  GLYPH['Z2']='  █  '
  GLYPH['Z3']=' █   '
  GLYPH['Z4']='█████'
  GLYPH['00']=' ███ '
  GLYPH['01']='█  ██'
  GLYPH['02']='█ █ █'
  GLYPH['03']='██  █'
  GLYPH['04']=' ███ '
  GLYPH['10']='  █  '
  GLYPH['11']=' ██  '
  GLYPH['12']='  █  '
  GLYPH['13']='  █  '
  GLYPH['14']='█████'
  GLYPH['20']=' ███ '
  GLYPH['21']='█   █'
  GLYPH['22']='  ██ '
  GLYPH['23']=' █   '
  GLYPH['24']='█████'
  GLYPH['30']='████ '
  GLYPH['31']='    █'
  GLYPH['32']=' ███ '
  GLYPH['33']='    █'
  GLYPH['34']='████ '
  GLYPH['40']='   █ '
  GLYPH['41']='  ██ '
  GLYPH['42']=' █ █ '
  GLYPH['43']='█████'
  GLYPH['44']='   █ '
  GLYPH['50']='█████'
  GLYPH['51']='█    '
  GLYPH['52']='████ '
  GLYPH['53']='    █'
  GLYPH['54']='████ '
  GLYPH['60']=' ███ '
  GLYPH['61']='█    '
  GLYPH['62']='████ '
  GLYPH['63']='█   █'
  GLYPH['64']=' ███ '
  GLYPH['70']='█████'
  GLYPH['71']='    █'
  GLYPH['72']='   █ '
  GLYPH['73']='  █  '
  GLYPH['74']='  █  '
  GLYPH['80']=' ███ '
  GLYPH['81']='█   █'
  GLYPH['82']=' ███ '
  GLYPH['83']='█   █'
  GLYPH['84']=' ███ '
  GLYPH['90']=' ███ '
  GLYPH['91']='█   █'
  GLYPH['92']=' ████'
  GLYPH['93']='    █'
  GLYPH['94']=' ███ '
  GLYPH[' 0']='     '
  GLYPH[' 1']='     '
  GLYPH[' 2']='     '
  GLYPH[' 3']='     '
  GLYPH[' 4']='     '
  GLYPH['-0']='     '
  GLYPH['-1']='     '
  GLYPH['-2']='█████'
  GLYPH['-3']='     '
  GLYPH['-4']='     '
  GLYPH['_0']='     '
  GLYPH['_1']='     '
  GLYPH['_2']='     '
  GLYPH['_3']='     '
  GLYPH['_4']='█████'
  GLYPH['.0']='     '
  GLYPH['.1']='     '
  GLYPH['.2']='     '
  GLYPH['.3']='     '
  GLYPH['.4']='  █  '
  GLYPH['!0']='  █  '
  GLYPH['!1']='  █  '
  GLYPH['!2']='  █  '
  GLYPH['!3']='     '
  GLYPH['!4']='  █  '

# Build big-name lines (max 10 chars for phone screens)
UPPER=$(printf '%s' "$NAME" | tr '[:lower:]' '[:upper:]' | cut -c1-10)
build_lines() {
  local row i ch line
  for row in 0 1 2 3 4; do
    line=""
    for ((i=0;i<${#UPPER};i++)); do
      ch="${UPPER:i:1}"
      line+="${GLYPH[$ch$row]:-     } "
    done
    printf '%s\n' "$line"
  done
}

gradient_line() {
  local text="$1" i=0 ch
  while IFS= read -r -n1 ch; do
    [ -z "$ch" ] && continue
    printf '\033[38;5;%sm%s' "${COLORS[$((i % ${#COLORS[@]}))]}" "$ch"
    i=$((i+1))
  done <<EOF2
$text
EOF2
  printf '\033[0m\n'
}

solid_line() { printf '\033[38;5;%sm%s\033[0m\n' "$1" "$2"; }

render_name() {
  local fill="$1" line
  while IFS= read -r line; do
    line=$(printf '%s' "$line" | sed "s/█/$fill/g")
    if [ "$fill" = "GRADIENT" ]; then :; fi
    gradient_line "$line"
  done <<EOF3
$(build_lines)
EOF3
}

typewriter() {
  local text="$1" i
  if [ "$ANIMATE" = "1" ] && [ -t 1 ]; then
    for ((i=0;i<${#text};i++)); do printf '%s' "${text:i:1}"; sleep 0.015; done; printf '\n'
  else printf '%s\n' "$text"; fi
}

spinner() {
  [ "$ANIMATE" = "1" ] && [ -t 1 ] || return 0
  local frames='⠋⠙⠹⠸⠼⠴⠦⠧⠇⠏' i
  for i in $(seq 1 12); do
    printf '\r\033[38;5;51m%s\033[0m Loading secure shell...' "${frames:i%10:1}"; sleep 0.05
  done
  printf '\r\033[K'
}

clear 2>/dev/null || true
spinner

case "$STYLE" in
  block)   render_name "█" ;;
  outline) render_name "░" ;;
  digital) render_name "▓" ;;
  hacker)
    while IFS= read -r line; do solid_line 46 "$(printf '%s' "$line" | sed 's/█/#/g')"; done <<EOF4
$(build_lines)
EOF4
    solid_line 40 "[ root access granted ]" ;;
  royal)
    gradient_line "♛ ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ ♛"
    render_name "█"
    gradient_line "♛ ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━ ♛" ;;
  cyber)
    gradient_line "◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤"
    render_name "▚"
    gradient_line "◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤" ;;
  frame)
    gradient_line "╔════════════════════════════════════════════════╗"
    render_name "█"
    gradient_line "╚════════════════════════════════════════════════╝" ;;
  minimal)
    printf '\033[1;38;5;51m  %s\033[0m\n' "$(printf '%s' "$UPPER" | sed 's/./& /g')"
    gradient_line "  ────────────────────────────────" ;;
  *) echo "Unknown style: $STYLE (try --list)" >&2; exit 1;;
esac

gradient_line '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
printf '\033[1;38;5;51m  ⚡ TERMUX PRO\033[0m  \033[38;5;244m|  Professional Animated Banner v2\033[0m\n'
typewriter "  Welcome back, ${NAME}! Your terminal is ready."
printf '\033[38;5;244m  ────────────────────────────────────────────────────\033[0m\n'
printf '  \033[38;5;82m●\033[0m User    : %s\n' "$(whoami 2>/dev/null || echo user)"
printf '  \033[38;5;82m●\033[0m Host    : %s\n' "$(hostname 2>/dev/null || echo localhost)"
printf '  \033[38;5;82m●\033[0m Date    : %s\n' "$(date '+%A, %d %B %Y  %I:%M %p')"
printf '  \033[38;5;82m●\033[0m Style   : %s  |  Theme: %s  |  Prompt: %s\n' "$STYLE" "$THEME" "$PROMPT_STYLE"
gradient_line '━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━'
printf '\033[3;38;5;220m  "Code. Learn. Build. Repeat."\033[0m\n\n'
