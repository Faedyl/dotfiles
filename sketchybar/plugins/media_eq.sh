#!/bin/bash
# Equalizer animation daemon. Args: $1 = sketchybar item name.

NAME="$1"
BARS=(▁ ▂ ▃ ▄ ▅ ▆ ▇)
LEN=${#BARS[@]}

trap 'exit 0' TERM INT

while true; do
  ICON="${BARS[$((RANDOM % LEN))]}${BARS[$((RANDOM % LEN))]}${BARS[$((RANDOM % LEN))]}"
  sketchybar --set "$NAME" icon="$ICON"
  sleep 0.15
done
