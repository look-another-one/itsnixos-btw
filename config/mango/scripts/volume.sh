#!/usr/bin/env bash
# usage: volume.sh up|down
case "$1" in
  up)   wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+ ;;
  down) wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%- ;;
  *)    echo "usage: $0 up|down" >&2; exit 1 ;;
esac
