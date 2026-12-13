#!/bin/bash

BAT="/sys/class/power_supply/BAT1"
[ ! -d "$BAT" ] && exit 0

exec 9>/tmp/batterylock
flock -n 9 || exit 1

NOTIFIED=""

while true; do
    CAP=$(cat "$BAT/capacity")
    STAT=$(cat "$BAT/status")

    if [ "$STAT" = "Discharging" ] && [ "$CAP" -le 25 ]; then
        if [ "$NOTIFIED" != "low" ]; then
            dunstify -u critical "Low Battery: ${CAP}%" "Plug in your charger"
            NOTIFIED="low"
        fi
    elif [ "$STAT" != "Discharging" ] && [ "$CAP" -eq 100 ]; then
        if [ "$NOTIFIED" != "full" ]; then
            dunstify -u low "Battery Full: ${CAP}%" "Unplug your charger"
            NOTIFIED="full"
        fi
    else
        NOTIFIED=""
    fi
	sleep 60
done
