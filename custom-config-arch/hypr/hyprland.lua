-- Lean Hyprland 0.57.2 Lua config (NeuralNine aesthetic + Caelestia muscle memory)

------------------
---- MONITORS ----
------------------

hl.monitor({ output = "eDP-1", mode = "1920x1080@120", position = "0x0", scale = 1 })
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })

------------------
---- PROGRAMS ----
------------------

local terminal    = "alacritty"
local menu        = "pkill -x rofi || rofi -show drun -theme " .. os.getenv("HOME") .. "/.config/rofi/launcher.rasi"
local browser     = "firefox"
local editor      = "code"
local fileManager = "thunar"
local mainMod     = "SUPER"

-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
    hl.exec_cmd("gnome-keyring-daemon --start --components=secrets")
    hl.exec_cmd("/usr/lib/hyprpolkitagent/hyprpolkitagent")
    hl.exec_cmd("waybar")
    hl.exec_cmd("mako")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
    hl.exec_cmd("mpris-proxy")
    hl.exec_cmd(os.getenv("HOME") .. "/.config/hypr/battery-warn.sh")
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("GDK_BACKEND", "wayland,x11")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_QPA_PLATFORMTHEME", "qtengine")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("SDL_VIDEODRIVER", "wayland,x11,windows")
hl.env("CLUTTER_BACKEND", "wayland")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")
hl.env("_JAVA_AWT_WM_NONREPARENTING", "1")

-----------------------
---- LOOK AND FEEL ----
-----------------------

local ok, colors = pcall(dofile, os.getenv("HOME") .. "/.config/hypr/colors.lua")
if not ok or type(colors) ~= "table" then
    colors = {
        active_1 = "rgba(33ccffee)",
        active_2 = "rgba(00ff99ee)",
        inactive = "rgba(595959aa)",
    }
end

hl.config({
    general = {
        gaps_in          = 5,
        gaps_out         = 10,
        border_size      = 2,
        resize_on_border = false,
        allow_tearing    = false,
        layout           = "dwindle",
        col = {
            active_border   = { colors = { colors.active_1, colors.active_2 }, angle = 45 },
            inactive_border = colors.inactive,
        },
    },
    decoration = {
        rounding         = 12,
        rounding_power   = 2,
        active_opacity   = 0.95,
        inactive_opacity = 0.88,
        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a,
        },
        blur = {
            enabled           = true,
            size              = 8,
            passes            = 2,
            ignore_opacity    = true,
            new_optimizations = true,
            popups            = true,
            special           = true,
            xray              = false,
            vibrancy          = 0.1696,
        },
    },
    animations = { enabled = true },
    dwindle    = { preserve_split = true },
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo   = true,
        middle_click_paste      = false,
    },
    input = {
        kb_layout                   = "us",
        follow_mouse                = 2,
        float_switch_override_focus = 0,
        repeat_delay                = 250,
        repeat_rate                 = 35,
        sensitivity                 = 0,
        touchpad = {
            natural_scroll       = true,
            disable_while_typing = true,
        },
    },
    gestures = {
        workspace_swipe_distance                 = 700,
        workspace_swipe_cancel_ratio             = 0.15,
        workspace_swipe_min_speed_to_force       = 5,
        workspace_swipe_direction_lock           = true,
        workspace_swipe_direction_lock_threshold = 10,
        workspace_swipe_create_new               = true,
    },
})

-- Stock HyDE animation curves & transitions
hl.curve("wind",   { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })
hl.curve("winIn",  { type = "bezier", points = { { 0.1, 1.1 },  { 0.1, 1.1 } } })
hl.curve("winOut", { type = "bezier", points = { { 0.3, -0.3 }, { 0, 1 } } })
hl.curve("liner",  { type = "bezier", points = { { 1, 1 },      { 1, 1 } } })

hl.animation({ leaf = "global",           enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "windows",          enabled = true, speed = 6,  bezier = "wind",   style = "slide" })
hl.animation({ leaf = "windowsIn",        enabled = true, speed = 6,  bezier = "winIn",  style = "slide" })
hl.animation({ leaf = "windowsOut",       enabled = true, speed = 5,  bezier = "winOut", style = "slide" })
hl.animation({ leaf = "windowsMove",      enabled = true, speed = 5,  bezier = "wind",   style = "slide" })
hl.animation({ leaf = "border",           enabled = true, speed = 1,  bezier = "liner" })
hl.animation({ leaf = "borderangle",      enabled = true, speed = 30, bezier = "liner",  style = "loop" })
hl.animation({ leaf = "fade",             enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "layersIn",         enabled = true, speed = 4,  bezier = "wind",   style = "popin 85%" })
hl.animation({ leaf = "layersOut",        enabled = true, speed = 3,  bezier = "winOut", style = "fade" })
hl.animation({ leaf = "workspaces",       enabled = true, speed = 5,  bezier = "wind",   style = "slide" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 5,  bezier = "wind",   style = "slidevert" })

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

---------------------
---- KEYBINDINGS ----
---------------------

local locked           = { locked = true }
local repeating        = { repeating = true }
local locked_repeating = { locked = true, repeating = true }
local mouse            = { mouse = true }

-- Apps & launcher
hl.bind(mainMod .. " + T",      hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + D",      hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + W",      hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + C",      hl.dsp.exec_cmd(editor))
hl.bind(mainMod .. " + E",      hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + L",      hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + V",      hl.dsp.exec_cmd("pkill fuzzel || cliphist list | fuzzel --dmenu | cliphist decode | wl-copy"))
hl.bind(mainMod .. " + K",      hl.dsp.exec_cmd(os.getenv("HOME") .. "/.config/hypr/keybinds-menu.sh"))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd(os.getenv("HOME") .. "/.config/hypr/wallpaper-picker.sh"))
hl.bind(
    "CTRL + ALT + Delete",
    hl.dsp.exec_cmd("pkill -x wlogout || wlogout -b 2 -c 0 -r 0 -L 580 -R 580 -T 280 -B 280 -p layer-shell")
)

-- Screenshots
hl.bind("Print", hl.dsp.exec_cmd([[sh -c 'mkdir -p ~/Pictures/Screenshots && f=~/Pictures/Screenshots/$(date +%Y%m%d_%H%M%S).png && grim "$f" && wl-copy < "$f" && notify-send "Screenshot" "Saved & copied"']]))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd([[sh -c 'g=$(slurp) || exit 0; grim -g "$g" - | wl-copy && notify-send "Screenshot" "Region copied to clipboard"']]))
hl.bind(mainMod .. " + CTRL + S",  hl.dsp.exec_cmd([[sh -c 'g=$(slurp) || exit 0; mkdir -p ~/Pictures/Screenshots && grim -g "$g" - | satty -f - -o ~/Pictures/Screenshots/satty_$(date +%Y%m%d_%H%M%S).png --copy-command wl-copy --early-exit']]))

-- Window management
hl.bind(mainMod .. " + Q",           hl.dsp.window.close())
hl.bind(mainMod .. " + ALT + Space", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + F",           hl.dsp.window.fullscreen({ mode = "fullscreen" }))
hl.bind(mainMod .. " + SHIFT + F",   hl.dsp.window.fullscreen({ mode = "maximized" }))
hl.bind(mainMod .. " + P",           hl.dsp.window.pin())
hl.bind(mainMod .. " + G",           hl.dsp.layout("togglesplit"))

for _, dir in ipairs({ "left", "right", "up", "down" }) do
    hl.bind(mainMod .. " + " .. dir,          hl.dsp.focus({ direction = dir }))
    hl.bind(mainMod .. " + SHIFT + " .. dir,  hl.dsp.window.move({ direction = dir }))
end

hl.bind(mainMod .. " + Minus",         hl.dsp.window.resize({ x = -40, y = 0, relative = true }),   repeating)
hl.bind(mainMod .. " + Equal",         hl.dsp.window.resize({ x = 40,  y = 0, relative = true }),   repeating)
hl.bind(mainMod .. " + SHIFT + Minus", hl.dsp.window.resize({ x = 0,   y = -40, relative = true }), repeating)
hl.bind(mainMod .. " + SHIFT + Equal", hl.dsp.window.resize({ x = 0,   y = 40, relative = true }),  repeating)

hl.bind("ALT + Tab",         hl.dsp.window.cycle_next(),                 repeating)
hl.bind("ALT + SHIFT + Tab", hl.dsp.window.cycle_next({ next = false }), repeating)

-- Workspaces 1..10
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i, follow = false }))
    hl.bind(mainMod .. " + ALT + " .. key,   hl.dsp.window.move({ workspace = i }))
end

hl.bind("CTRL + " .. mainMod .. " + right", hl.dsp.focus({ workspace = "e+1" }), repeating)
hl.bind("CTRL + " .. mainMod .. " + left",  hl.dsp.focus({ workspace = "e-1" }), repeating)
hl.bind(mainMod .. " + Page_Down",          hl.dsp.focus({ workspace = "e+1" }), repeating)
hl.bind(mainMod .. " + Page_Up",            hl.dsp.focus({ workspace = "e-1" }), repeating)
hl.bind(mainMod .. " + mouse_down",         hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",           hl.dsp.focus({ workspace = "e-1" }))

-- Scratchpad
hl.bind(mainMod .. " + S",       hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + ALT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Spotify special workspace
hl.bind("ALT + S", function()
    hl.dispatch(hl.dsp.workspace.toggle_special("spotify"))
    hl.exec_cmd("pgrep -x spotify >/dev/null || spotify")
end)

-- Mouse drag / resize
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   mouse)
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), mouse)

-- Volume & brightness (live mako OSD)
local osd = os.getenv("HOME") .. "/.config/hypr/osd.sh "
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd(osd .. "vol-up"),      locked_repeating)
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd(osd .. "vol-down"),    locked_repeating)
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd(osd .. "vol-mute"),    locked)
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd(osd .. "mic-mute"),    locked)
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd(osd .. "bright-up"),   locked_repeating)
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(osd .. "bright-down"), locked_repeating)

-- Media
hl.bind("XF86AudioNext",              hl.dsp.exec_cmd("playerctl next"),       locked)
hl.bind("XF86AudioPrev",              hl.dsp.exec_cmd("playerctl previous"),   locked)
hl.bind("XF86AudioPlay",              hl.dsp.exec_cmd("playerctl play-pause"), locked)
hl.bind("XF86AudioPause",             hl.dsp.exec_cmd("playerctl play-pause"), locked)
hl.bind("CTRL + " .. mainMod .. " + Space", hl.dsp.exec_cmd("playerctl play-pause"), locked)
hl.bind("CTRL + " .. mainMod .. " + Equal", hl.dsp.exec_cmd("playerctl next"),       locked)
hl.bind("CTRL + " .. mainMod .. " + Minus", hl.dsp.exec_cmd("playerctl previous"),   locked)

----------------------
---- WINDOW RULES ----
----------------------

hl.window_rule({
    name           = "suppress-maximize-events",
    match          = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    name     = "fix-xwayland-drags",
    match    = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})

hl.window_rule({
    name      = "spotify-special",
    match     = { class = "^([Ss]potify)$" },
    workspace = "special:spotify",
})

hl.window_rule({
    name   = "floating-popups",
    match  = { class = "^(org\\.pulseaudio\\.pavucontrol|pavucontrol|blueman-manager|nm-connection-editor)$" },
    float  = true,
    center = true,
    size   = "800 520",
})

hl.layer_rule({
    name         = "mako-blur",
    match        = { namespace = "^notifications$" },
    blur         = true,
    ignore_alpha = 0.2,
})

hl.layer_rule({
    name         = "rofi-blur",
    match        = { namespace = "^rofi$" },
    blur         = true,
    ignore_alpha = 0.2,
})

hl.layer_rule({
    name         = "wlogout-blur",
    match        = { namespace = "^logout_dialog$" },
    blur         = true,
    ignore_alpha = 0.2,
})
