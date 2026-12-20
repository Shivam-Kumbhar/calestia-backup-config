# Custom Arch Linux + Hyprland Config

Lean Hyprland 0.57.2 (Lua) + Waybar + Alacritty (fish) + Starship + rofi + wlogout + fuzzel + mako setup.

## Contents
- `hypr/` — `hyprland.lua` (stock HyDE animations + blur rules + Caelestia keybinds), `colors.lua` (auto-generated from wallpaper), `hypridle.conf`, `hyprlock.conf`, `hyprlock_colors.conf`, `hyprpaper.conf`, `keybinds-menu.sh`, `wallpaper-picker.sh`, `update-colors.sh`, `osd.sh`, `battery-warn.sh`
- `waybar/` — `28px` top bar (`arch.svg`, workspaces, window title, tray, network, bluetooth, disk, cpu, memory, battery, pulseaudio, `DD/MM/YYYY` clock, `wlogout` power button)
- `rofi/` — split-panel HyDE-style app launcher (`launcher.rasi`, `500×600` wallpaper preview + frosted list) & `4×2` wallpaper thumbnail grid (`wallpaper.rasi`)
- `wlogout/` — 2×2 outer-rounded power menu grid (`layout`, `style.css`, wallpaper-themed `colors.css`)
- `mako/` — bottom-right frosted glass 4s notifications + `1.5s` volume/brightness OSD bars
- `alacritty/` — dark theme, `JetBrainsMono Nerd Font Mono`, `fish` shell, window padding
- `fuzzel/` — launcher theme (used for `SUPER + K` shortcuts & `SUPER + V` clipboard)
- `fish/` — clean `config.fish` + empty `fish_greeting.fish`
- `starship.toml` — Arch symbol (``) before prompt character
- `.bashrc` — clean `PATH`/`fnm` order + `lmstudio` alias (doesn't shadow VS Code)

## Quick Restore
Copy each folder back into `~/.config/`, copy `.bashrc` to `~/.bashrc`, `chmod +x ~/.config/hypr/*.sh`, and run `~/.config/hypr/update-colors.sh <path-to-wallpaper>` to regenerate `rofi/current-wall.jpg` and dynamic colors.
