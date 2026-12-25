#!/usr/bin/env bash
# wofi menu for tomat (pomodoro). Bound to right click in waybar.

start() { tomat stop 2>/dev/null || true; tomat start -w "$1" -b "$2"; }

choice=$(printf '%s\n' \
  "Start 25/5" \
  "Start 50/10" \
  "Start 90/20" \
  "Custom..." \
  "Pause/Resume" \
  "Skip phase" \
  "Stop" \
  | wofi --dmenu --prompt "Tomat" --lines 7 --width 250)

case "$choice" in
  "Start 25/5")   start 25 5 ;;
  "Start 50/10")  start 50 10 ;;
  "Start 90/20")  start 90 20 ;;
  "Custom...")
    input=$(wofi --dmenu --prompt "work break (min), e.g. 40 8" --lines 0 </dev/null)
    read -r w b <<<"$input"
    [[ "$w" =~ ^[0-9]+$ && "$b" =~ ^[0-9]+$ ]] && start "$w" "$b"
    ;;
  "Pause/Resume") tomat toggle ;;
  "Skip phase")   tomat skip ;;
  "Stop")         tomat stop ;;
esac
