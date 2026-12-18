#!/usr/bin/env bash
# Termux Pro Banner — prompt styles (the $ area). Source this from ~/.bashrc
CONFIG_DIR="$HOME/.termux-pro-banner"
[ -f "$CONFIG_DIR/config.sh" ] && . "$CONFIG_DIR/config.sh"
PROMPT_STYLE="${BANNER_PROMPT:-neon}"
NAME_LC=$(printf '%s' "${BANNER_NAME:-khan}" | tr '[:upper:]' '[:lower:]')

case "$PROMPT_STYLE" in
  classic)   PS1='\[\e[32m\]\u@\h\[\e[0m\]:\[\e[34m\]\w\[\e[0m\]\$ ' ;;
  hacker)    PS1='\[\e[1;32m\]root@'"$NAME_LC"'\[\e[0m\]:\[\e[32m\]\w\[\e[0m\]# ' ;;
  arrow)     PS1='\[\e[36m\]\w \[\e[1;35m\]❯\[\e[0m\] ' ;;
  powerline) PS1='\[\e[48;5;33;38;5;15m\] \u \[\e[48;5;240;38;5;33m\]▶\[\e[48;5;240;38;5;15m\] \w \[\e[0;38;5;240m\]▶\[\e[0m\] ' ;;
  minimal)   PS1='\[\e[37m\]\$\[\e[0m\] ' ;;
  neon)      PS1='\[\e[1;38;5;51m\]⚡'"${BANNER_NAME:-KHAN}"'\[\e[38;5;244m\]@\[\e[38;5;207m\]termux\[\e[0m\] \[\e[38;5;220m\]\w\[\e[0m\] \[\e[1;38;5;82m\]\$\[\e[0m\] ' ;;
  matrix)    PS1='\[\e[1;32m\]['"$NAME_LC"'@matrix \W]\$\[\e[0m\] ' ;;
  royal)     PS1='\[\e[1;38;5;220m\]♛ '"${BANNER_NAME:-KHAN}"'\[\e[0m\] \[\e[38;5;244m\]\w\[\e[0m\] \[\e[1;38;5;220m\]❯\[\e[0m\] ' ;;
  *)         PS1='\[\e[32m\]\u@\h\[\e[0m\]:\[\e[34m\]\w\[\e[0m\]\$ ' ;;
esac
export PS1
