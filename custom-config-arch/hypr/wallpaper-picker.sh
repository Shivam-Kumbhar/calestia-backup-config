#!/bin/sh
pkill -x rofi && exit 0

WALL_DIR="$HOME/Pictures/Wallpapers"
THUMB_DIR="$HOME/.cache/wall-thumbs"
THEME="$HOME/.config/rofi/wallpaper.rasi"
CONF="$HOME/.config/hypr/hyprpaper.conf"

mkdir -p "$THUMB_DIR"

CHOICE=$(
    find "$WALL_DIR" -maxdepth 1 -type f \( -iname '*.png' -o -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.webp' \) | sort |
    while IFS= read -r img; do
        name=$(basename "$img")
        thumb="$THUMB_DIR/${name}.jpg"
        if [ ! -f "$thumb" ] || [ "$img" -nt "$thumb" ]; then
            magick "$img" -thumbnail 320x180^ -gravity center -extent 320x180 -quality 82 "$thumb" 2>/dev/null || thumb="$img"
        fi
        printf '%s\0icon\x1f%s\n' "$name" "$thumb"
    done | rofi -dmenu -i -show-icons -p "Wallpaper" -theme "$THEME"
)

[ -z "$CHOICE" ] && exit 0

FULL="$WALL_DIR/$CHOICE"
[ -f "$FULL" ] || exit 1

hyprctl hyprpaper wallpaper "eDP-1,$FULL,cover"

cat > "$CONF" <<EOF
wallpaper {
    monitor = eDP-1
    path = $FULL
    fit_mode = cover
}

splash = false
EOF

"$HOME/.config/hypr/update-colors.sh" "$FULL"

command -v notify-send >/dev/null 2>&1 && notify-send "Wallpaper" "$CHOICE"
