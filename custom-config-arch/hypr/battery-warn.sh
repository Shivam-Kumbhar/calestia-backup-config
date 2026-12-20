#!/bin/sh
# Low-battery alert daemon (20% warning, 10% critical — once per discharge)
BAT=$(find /sys/class/power_supply -maxdepth 1 -name 'BAT*' | head -n 1)
[ -n "$BAT" ] || exit 0

warned_20=0
warned_10=0

while true; do
    cap=$(cat "$BAT/capacity" 2>/dev/null)
    status=$(cat "$BAT/status" 2>/dev/null)

    if [ "$status" = "Discharging" ] && [ -n "$cap" ]; then
        if [ "$cap" -le 10 ] && [ "$warned_10" -eq 0 ]; then
            notify-send -u critical "Battery Critical" "${cap}% remaining — plug in now!"
            warned_10=1
            warned_20=1
        elif [ "$cap" -le 20 ] && [ "$warned_20" -eq 0 ]; then
            notify-send -u normal "Battery Low" "${cap}% remaining — plug in charger"
            warned_20=1
        fi
    else
        warned_20=0
        warned_10=0
    fi

    sleep 60
done
