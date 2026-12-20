#!/bin/sh
case "$1" in
    vol-up)
        wpctl set-mute @DEFAULT_AUDIO_SINK@ 0
        wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+
        ;;
    vol-down)
        wpctl set-mute @DEFAULT_AUDIO_SINK@ 0
        wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-
        ;;
    vol-mute)
        wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
        ;;
    mic-mute)
        wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle
        state=$(wpctl get-volume @DEFAULT_AUDIO_SOURCE@)
        case "$state" in
            *MUTED*) notify-send -a osd -h string:x-canonical-private-synchronous:osd -t 1500 "Mic" "Muted" ;;
            *)       notify-send -a osd -h string:x-canonical-private-synchronous:osd -t 1500 "Mic" "Active" ;;
        esac
        exit 0
        ;;
    bright-up)
        brightnessctl -e4 -n2 set 5%+ >/dev/null
        ;;
    bright-down)
        brightnessctl -e4 -n2 set 5%- >/dev/null
        ;;
    *)
        exit 1
        ;;
esac

case "$1" in
    vol-*)
        info=$(wpctl get-volume @DEFAULT_AUDIO_SINK@)
        pct=$(printf '%s' "$info" | awk '{printf "%d", $2 * 100 + 0.5}')
        case "$info" in
            *MUTED*) notify-send -a osd -h string:x-canonical-private-synchronous:osd -h int:value:0 -t 1500 "Volume" "Muted" ;;
            *)       notify-send -a osd -h string:x-canonical-private-synchronous:osd -h int:value:"$pct" -t 1500 "Volume" "${pct}%" ;;
        esac
        ;;
    bright-*)
        pct=$(brightnessctl -m | cut -d, -f4 | tr -d '%')
        notify-send -a osd -h string:x-canonical-private-synchronous:osd -h int:value:"$pct" -t 1500 "Brightness" "${pct}%"
        ;;
esac
