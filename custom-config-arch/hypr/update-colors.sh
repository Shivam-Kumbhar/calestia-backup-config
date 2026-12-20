#!/bin/sh
set -e

IMG="$1"
[ -f "$IMG" ] || exit 1

NAME=$(basename "$IMG")
THUMB="$HOME/.cache/wall-thumbs/${NAME}.jpg"
SRC="$IMG"
[ -f "$THUMB" ] && SRC="$THUMB"

OUT_LUA="$HOME/.config/hypr/colors.lua"
MAKO_CONF="$HOME/.config/mako/config"

eval "$(python3 - "$SRC" <<'EOF'
import colorsys, re, subprocess, sys

src = sys.argv[1]
r = subprocess.run(
    ["magick", f"{src}[0]", "-resize", "128x128!", "-colors", "12", "-unique-colors", "txt:-"],
    capture_output=True, text=True, check=True,
)

cands = []
for line in r.stdout.splitlines():
    m = re.search(r"#([0-9A-Fa-f]{6})", line)
    if not m:
        continue
    hx = m.group(1).lower()
    ri, gi, bi = int(hx[0:2], 16) / 255, int(hx[2:4], 16) / 255, int(hx[4:6], 16) / 255
    h, s, v = colorsys.rgb_to_hsv(ri, gi, bi)
    # Prefer rich, visible colors (not pitch black or washed-out white)
    score = s * (1.0 - abs(v - 0.70))
    cands.append((score, h, s, v, hx))

cands.sort(reverse=True)

def boost(h, s, v):
    s = max(0.55, min(0.95, s * 1.15))
    v = max(0.70, min(0.95, v * 1.1))
    ri, gi, bi = colorsys.hsv_to_rgb(h, s, v)
    return f"{int(ri*255):02x}{int(gi*255):02x}{int(bi*255):02x}"

def dim(h, s):
    ri, gi, bi = colorsys.hsv_to_rgb(h, min(0.35, s * 0.5), 0.35)
    return f"{int(ri*255):02x}{int(gi*255):02x}{int(bi*255):02x}"

if not cands or cands[0][0] < 0.08:
    c1, c2, ci = "33ccff", "00ff99", "595959"
else:
    _, h1, s1, v1, _ = cands[0]
    c1 = boost(h1, s1, v1)
    ci = dim(h1, s1)
    c2 = None
    for _, h2, s2, v2, _ in cands[1:]:
        dh = min(abs(h1 - h2), 1.0 - abs(h1 - h2))
        if dh > 0.08:
            c2 = boost(h2, s2, v2)
            break
    if not c2:
        c2 = boost((h1 + 0.12) % 1.0, s1, v1)

print(f"C1={c1}")
print(f"C2={c2}")
print(f"CI={ci}")
EOF
)"

cat > "$OUT_LUA" <<EOF
return {
    active_1 = "rgba(${C1}ee)",
    active_2 = "rgba(${C2}ee)",
    inactive = "rgba(${CI}aa)",
    hex      = "#${C1}",
}
EOF

if [ -f "$MAKO_CONF" ]; then
    sed -i "s|^border-color=#[0-9a-fA-F]\{6,8\}|border-color=#${C1}cc|" "$MAKO_CONF"
    # Keep low/high urgency overrides clean
    sed -i '/^\[urgency=low\]/,/^\[/{s|^border-color=.*|border-color=#5c6370aa|}' "$MAKO_CONF"
    sed -i '/^\[urgency=high\]/,/^\[/{s|^border-color=.*|border-color=#e06c75ee|}' "$MAKO_CONF"
    pgrep -x mako >/dev/null 2>&1 && makoctl reload >/dev/null 2>&1 || true
fi

hyprctl reload >/dev/null 2>&1 || true
