#!/usr/bin/env bash
pkill -x fuzzel && exit 0

SELECTED=$(printf "  Clear History\n$(cliphist list)" | fuzzel --dmenu --config ~/.config/fuzzel/clipconfig)
[[ -z "$SELECTED" ]] && exit 0

if [[ "$SELECTED" == "  Clear History" ]]; then
  cliphist wipe
  notify-send "Clipboard" "History cleared"
else
  echo "$SELECTED" | cliphist decode | wl-copy
fi
