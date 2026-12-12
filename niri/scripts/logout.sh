#!/usr/bin/env bash

pkill -x fuzzel && exit 0

CHOSEN=$(printf "  Lock\n  Suspend\n  Hibernate\n  Logout\n  Reboot\n  Shutdown" | fuzzel --dmenu --config ~/.config/fuzzel/shutconfig)

case "$CHOSEN" in
  "  Lock")      swaylock;;
  "  Suspend")   systemctl suspend ;;
  "  Hibernate") systemctl hibernate ;;
  "  Logout")    niri msg action quit ;;
  "  Reboot")    systemctl reboot ;;
  "  Shutdown")  systemctl poweroff ;;
esac
