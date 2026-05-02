#!/bin/sh

# Active space: filled lavender pill with dark text + app strip.
# Inactive: transparent background, dim icon, app strip collapsed to width 0.
# label.width is animatable (label.drawing is not), so 0 <-> dynamic tweens
# smoothly and the pill grows/shrinks instead of popping.

if [ "$SELECTED" = true ]; then
  sketchybar --animate sin 18 --set "$NAME" \
    background.color=0xffb4befe \
    icon.color=0xff11111b \
    label.color=0xff11111b \
    label.width=dynamic
else
  sketchybar --animate sin 18 --set "$NAME" \
    background.color=0x00000000 \
    icon.color=0xffa6adc8 \
    label.color=0xffb4befe \
    label.width=0
fi
