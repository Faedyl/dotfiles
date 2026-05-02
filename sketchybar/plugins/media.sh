#!/bin/bash

PIDFILE="/tmp/sketchybar-media-eq.pid"
EQ_SCRIPT="$CONFIG_DIR/plugins/media_eq.sh"

start_eq() {
  if [ -f "$PIDFILE" ] && kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
    return
  fi
  "$EQ_SCRIPT" "$NAME" >/dev/null 2>&1 &
  echo $! > "$PIDFILE"
}

stop_eq() {
  if [ -f "$PIDFILE" ]; then
    kill "$(cat "$PIDFILE")" 2>/dev/null
    rm -f "$PIDFILE"
  fi
}

DATA="$(media-control get 2>/dev/null)"

if [ -z "$DATA" ] || [ "$DATA" = "null" ]; then
  stop_eq
  sketchybar --set "$NAME" drawing=off
  exit 0
fi

PLAYING="$(echo "$DATA" | jq -r '.playing')"
TITLE="$(echo "$DATA" | jq -r '.title // empty')"
ARTIST="$(echo "$DATA" | jq -r '.artist // empty')"

if [ -z "$TITLE" ]; then
  stop_eq
  sketchybar --set "$NAME" drawing=off
  exit 0
fi

LABEL="$TITLE"
[ -n "$ARTIST" ] && LABEL="$TITLE — $ARTIST"

if [ "$PLAYING" = "true" ]; then
  start_eq
  sketchybar --set "$NAME" drawing=on label="$LABEL"
else
  stop_eq
  sketchybar --set "$NAME" drawing=on icon=􀊆 label="$LABEL"
fi
