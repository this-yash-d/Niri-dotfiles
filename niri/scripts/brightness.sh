#!/bin/bash
case $1 in
    up)   brightnessctl -d amdgpu_bl1 set 1%+ ;;
    down) b=$(brightnessctl -d amdgpu_bl1 get)
          m=$(brightnessctl -d amdgpu_bl1 max)
          [ $((b*100/m)) -gt 1 ] && brightnessctl -d amdgpu_bl1 set 1%- ;;
esac
brightnessctl -d amdgpu_bl1 get | awk -v max=$(brightnessctl -d amdgpu_bl1 max) '{print int($1/max*100)}' > /tmp/wobpipe
