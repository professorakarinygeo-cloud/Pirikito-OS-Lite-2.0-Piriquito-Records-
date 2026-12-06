#!/bin/bash
set -e
cd "$(dirname "$0")"
tigervncserver -kill :1 || true
tigervncserver :1 -localhost yes -SecurityTypes None -geometry 1280x720 -depth 24
if [ -f assets/wallpaper.jpeg ]; then
  DISPLAY=:1 xfconf-query -c xfce4-desktop -l | grep '/last-image$' | while read -r p; do DISPLAY=:1 xfconf-query -c xfce4-desktop -p "$p" -s "$PWD/assets/wallpaper.jpeg"; done
fi
exec websockify --web=/usr/share/novnc/ 6080 localhost:5901
