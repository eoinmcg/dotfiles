#!/bin/sh
# Helper for the tmux status bar.  Usage: status-info.sh uptime|battery
case "$1" in
  uptime)
    awk '{ s=int($1); d=int(s/86400); h=int((s-d*86400)/3600); m=int((s-d*86400-h*3600)/60)
           out=""; if (d>0) out=out d "d "; if (h>0) out=out h "h "; print out m "m" }' /proc/uptime
    ;;
  battery)
    for b in /sys/class/power_supply/BAT*; do
      [ -r "$b/capacity" ] || continue
      cap=$(cat "$b/capacity")
      case "$(cat "$b/status")" in
        Discharging) arrow="↓" ;;
        *)           arrow="↑" ;;
      esac
      printf '%s %s%%' "$arrow" "$cap"
      exit 0
    done
    ;;   # no battery (desktop): print nothing
esac
