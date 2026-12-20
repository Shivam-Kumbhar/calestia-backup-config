# Custom Arch Linux + Hyprland Config

Lean Hyprland 0.57.2 (Lua) + Waybar + Alacritty (fish) + Starship + fuzzel + rofi + mako setup.

## Contents
- `hypr/` — `hyprland.lua`, `colors.lua` (auto-generated from wallpaper), `hypridle.conf`, `hyprlock.conf`, `hyprlock_colors.conf`, `hyprpaper.conf`, `keybinds-menu.sh`, `wallpaper-picker.sh`, `update-colors.sh`, `osd.sh`, `battery-warn.sh`
- `waybar/` — `28px` top bar (`arch.svg`, workspaces, window title, tray, network, bluetooth, disk, cpu, memory, battery, pulseaudio, `DD/MM/YYYY` clock, power button)
- `alacritty/` — dark theme, `JetBrainsMono Nerd Font Mono`, `fish` shell, window padding
- `rofi/` — HyDE-style 4x2 wallpaper thumbnail grid theme (`wallpaper.rasi`)
- `mako/` — top-right rounded 4s toast + `1.5s` volume/brightness OSD bar
- `fuzzel/` — launcher theme (used for `SUPER + D`, `SUPER + K`, `SUPER + V`, power menu)
- `fish/` — clean `config.fish` + empty `fish_greeting.fish`
- `starship.toml` — Arch symbol (``) before prompt character
- `.bashrc` — clean `PATH`/`fnm` order + `lmstudio` alias (doesn't shadow VS Code)

## Quick Restore
Copy each folder back into `~/.config/`, copy `.bashrc` to `~/.bashrc`, and `chmod +x ~/.config/hypr/*.sh`.
