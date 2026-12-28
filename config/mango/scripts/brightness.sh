#!/usr/bin/env bash
dev=$(ls /sys/class/backlight | head -n1)
cur=$(< /sys/class/backlight/$dev/brightness)
max=$(< /sys/class/backlight/$dev/max_brightness)
step=$(( max / 20 ))
case "$1" in
  up)   new=$(( cur + step )); (( new > max )) && new=$max ;;
  down) new=$(( cur - step )); (( new < 1 ))   && new=1 ;;
  *)    exit 1 ;;
esac
busctl call org.freedesktop.login1 /org/freedesktop/login1/session/auto \
  org.freedesktop.login1.Session SetBrightness ssu backlight "$dev" "$new"
