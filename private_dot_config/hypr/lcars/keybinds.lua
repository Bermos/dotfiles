-- ═══════════════════════════════════════════════════════════════════════════
-- KEYBINDINGS (i3-inspired)
-- ═══════════════════════════════════════════════════════════════════════════

local mod  = "SUPER"
local dsp  = hl.dsp
local exec = dsp.exec_cmd

local function bind(keys, action, opts)
    hl.bind(keys, action, opts)
end

-- ───────────────────────────────────────────────────────────────────────────
-- APPLICATION LAUNCHERS
-- ───────────────────────────────────────────────────────────────────────────

bind(mod .. " + RETURN", exec("kitty"))
bind(mod .. " + D",      exec("wofi --show drun"))
bind(mod .. " + B",      exec("firefox"))
bind(mod .. " + E",      exec("thunar"))

-- ───────────────────────────────────────────────────────────────────────────
-- WINDOW MANAGEMENT
-- ───────────────────────────────────────────────────────────────────────────

bind(mod .. " + Q",         dsp.window.close())
bind(mod .. " + M",         dsp.exit())
bind(mod .. " + V",         dsp.window.float({ action = "toggle" }))
bind(mod .. " + P",         dsp.window.pseudo())
bind(mod .. " + J",         dsp.layout("togglesplit"))
bind(mod .. " + F",         dsp.window.fullscreen({ mode = "fullscreen" }))
bind(mod .. " + SHIFT + F", dsp.window.fullscreen({ mode = "maximized" }))

-- ───────────────────────────────────────────────────────────────────────────
-- FOCUS / MOVE / RESIZE (vim keys like i3, plus arrow keys)
-- ───────────────────────────────────────────────────────────────────────────

local directions = {
    { vim = "H", arrow = "left",  dir = "left",  dx = -50, dy = 0   },
    { vim = "L", arrow = "right", dir = "right", dx = 50,  dy = 0   },
    { vim = "K", arrow = "up",    dir = "up",    dx = 0,   dy = -50 },
    { vim = "J", arrow = "down",  dir = "down",  dx = 0,   dy = 50  },
}

for _, d in ipairs(directions) do
    for _, key in ipairs({ d.vim, d.arrow }) do
        -- NOTE: SUPER+J is also togglesplit above. Both fire (same as the old
        -- .conf). Remove one of them if that's not what you want.
        -- SUPER+L is the lock screen (see POWER MANAGEMENT); focus right = SUPER+right.
        if key ~= "L" then
            bind(mod .. " + " .. key, dsp.focus({ direction = d.dir }))
        end
        bind(mod .. " + SHIFT + " .. key, dsp.window.move({ direction = d.dir }))
        bind(mod .. " + CTRL + " .. key,  dsp.window.resize({ x = d.dx, y = d.dy, relative = true }))
    end
end

-- ───────────────────────────────────────────────────────────────────────────
-- WORKSPACES
-- ───────────────────────────────────────────────────────────────────────────

for i = 1, 10 do
    local key = tostring(i % 10) -- workspace 10 is on key 0
    bind(mod .. " + " .. key,                dsp.focus({ workspace = i }))
    bind(mod .. " + SHIFT + " .. key,        dsp.window.move({ workspace = i, follow = true }))
    bind(mod .. " + CTRL + SHIFT + " .. key, dsp.window.move({ workspace = i, follow = false })) -- silent
end

-- Cycle through workspaces
bind(mod .. " + TAB",         dsp.focus({ workspace = "e+1" }))
bind(mod .. " + SHIFT + TAB", dsp.focus({ workspace = "e-1" }))

-- Special workspace (scratchpad)
bind(mod .. " + S",         dsp.workspace.toggle_special("magic"))
bind(mod .. " + SHIFT + S", dsp.window.move({ workspace = "special:magic" }))

-- ───────────────────────────────────────────────────────────────────────────
-- MOUSE BINDINGS
-- ───────────────────────────────────────────────────────────────────────────

bind(mod .. " + mouse:272", dsp.window.drag(),   { mouse = true })
bind(mod .. " + mouse:273", dsp.window.resize(), { mouse = true })

-- Click (without dragging past binds.drag_threshold) to toggle floating
bind(mod .. " + mouse:272", dsp.window.float({ action = "toggle" }), { click = true })

-- Mouse wheel workspace switching
bind(mod .. " + mouse_down", dsp.focus({ workspace = "e+1" }))
bind(mod .. " + mouse_up",   dsp.focus({ workspace = "e-1" }))

-- ───────────────────────────────────────────────────────────────────────────
-- GROUPS (TABBED/STACKED LAYOUTS)
-- ───────────────────────────────────────────────────────────────────────────

bind(mod .. " + G",         dsp.group.toggle())
bind(mod .. " + T",         dsp.group.next())
bind(mod .. " + SHIFT + T", dsp.group.prev())

-- ───────────────────────────────────────────────────────────────────────────
-- SCREENSHOTS (requires grim, slurp, wl-copy)
-- ───────────────────────────────────────────────────────────────────────────

local shot = "~/Pictures/screenshot_$(date +%Y%m%d_%H%M%S).png"
bind("PRINT",                exec("grim - | wl-copy"))
bind("SHIFT + PRINT",        exec('grim -g "$(slurp)" - | wl-copy'))
bind("CTRL + PRINT",         exec("grim " .. shot))
bind("CTRL + SHIFT + PRINT", exec('grim -g "$(slurp)" ' .. shot))

-- ───────────────────────────────────────────────────────────────────────────
-- MEDIA KEYS
-- ───────────────────────────────────────────────────────────────────────────

local locked        = { locked = true }
local locked_repeat = { locked = true, repeating = true }

bind("XF86AudioPlay",  exec("playerctl play-pause"), locked)
bind("XF86AudioPause", exec("playerctl pause"),      locked)
bind("XF86AudioNext",  exec("playerctl next"),       locked)
bind("XF86AudioPrev",  exec("playerctl previous"),   locked)
bind("XF86AudioStop",  exec("playerctl stop"),       locked)

bind("XF86AudioRaiseVolume", exec("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"),     locked_repeat)
bind("XF86AudioLowerVolume", exec("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),     locked_repeat)
bind("XF86AudioMute",        exec("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),    locked)
bind("XF86AudioMicMute",     exec("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),  locked)

bind("XF86MonBrightnessUp",   exec("brightnessctl set 5%+"), locked_repeat)
bind("XF86MonBrightnessDown", exec("brightnessctl set 5%-"), locked_repeat)

-- ───────────────────────────────────────────────────────────────────────────
-- POWER MANAGEMENT
-- ───────────────────────────────────────────────────────────────────────────

bind(mod .. " + SHIFT + P", exec("~/.config/hypr/scripts/powermenu.sh"))
-- Lock screen (SUPER+SHIFT+L stays "move window right")
bind(mod .. " + L", exec("hyprlock"))

-- ───────────────────────────────────────────────────────────────────────────
-- CLIPBOARD HISTORY (requires cliphist)
-- ───────────────────────────────────────────────────────────────────────────

bind(mod .. " + C", exec("cliphist list | wofi --dmenu | cliphist decode | wl-copy"))
