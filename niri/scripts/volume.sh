#!/bin/bash
case $1 in
    up)   wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+ ;;
    down) wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%- ;;
    mute) wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle ;;
esac
wpctl get-volume @DEFAULT_AUDIO_SINK@ | grep -oP '[\d.]+' | awk '{print $1*100}' | cut -d. -f1 > /tmp/wobpipe
