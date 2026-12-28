#!/usr/bin/env bash
# play/pause the first MPRIS player found, using only busctl
player=$(busctl --user list --no-legend | awk '/^org\.mpris\.MediaPlayer2\./ {print $1; exit}')
[ -n "$player" ] && busctl --user call "$player" \
  /org/mpris/MediaPlayer2 org.mpris.MediaPlayer2.Player PlayPause
