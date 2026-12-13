#!/bin/bash

DIR='/sys/class/backlight/amdgpu_bl1'
MAX=$(cat "$DIR/max_brightness")
CUR=$(cat "$DIR/brightness")
VAR=$((MAX*10/100))

case "$1" in
up) NEW=$((CUR+VAR));;
down) NEW=$((CUR-VAR));;
*) exit 1;;
esac

if [ "$NEW" -gt "$MAX" ]; then
	NEW=$MAX
fi
if [ "$NEW" -lt 1 ]; then
	NEW=1
fi

echo "$NEW" > "$DIR/brightness"

PERCENT=$((NEW*100/MAX))
dunstify -a "Brightness" -u low -t 1500 \
	-h string:x-dunst-stack-tag:brightness \
	-h int:value:"PERCENT" \
	"Brightness: ${PERCENT}%"