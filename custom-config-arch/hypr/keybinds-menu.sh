#!/bin/sh
pkill fuzzel && exit 0

cat <<'EOF' | fuzzel --dmenu -p "Shortcuts > " -l 20 -w 58 >/dev/null
SUPER + K                Show this shortcuts menu
SUPER + SHIFT + W        Wallpaper picker
SUPER + T / Return       Terminal (alacritty)
SUPER + D                App launcher (fuzzel)
SUPER + W                Browser (firefox)
SUPER + C                Editor (code)
SUPER + E                File manager (thunar)
SUPER + Q                Close active window
SUPER + ALT + Space      Toggle floating
SUPER + F                Fullscreen
SUPER + SHIFT + F        Maximized
SUPER + P                Pin window
SUPER + G                Toggle dwindle split
SUPER + Arrows           Focus window
SUPER + SHIFT + Arrows   Move window
SUPER + - / = (+SHIFT)   Resize window
ALT + Tab / +SHIFT       Cycle windows
SUPER + 1..0             Switch workspace 1..10
SUPER + SHIFT + 1..0     Move window silently to 1..10
SUPER + ALT + 1..0       Move window & follow to 1..10
CTRL + SUPER + L/R       Previous / next workspace
SUPER + PageUp/Down      Previous / next workspace
SUPER + Mouse Wheel      Previous / next workspace
SUPER + S                Toggle scratchpad (magic)
SUPER + ALT + S          Move window to scratchpad
ALT + S                  Toggle Spotify special workspace
SUPER + L                Lock screen (hyprlock)
SUPER + V                Clipboard history
Print                    Full screenshot (save + copy)
SUPER + SHIFT + S        Region screenshot (copy)
SUPER + CTRL + S         Region screenshot (annotate in satty)
CTRL + ALT + Delete      Power menu (Lock/Sleep/Reboot/Off)
CTRL + SUPER + Space     Media play / pause
CTRL + SUPER + = / -     Media next / previous
SUPER + LMB / RMB drag   Move / resize window
EOF
