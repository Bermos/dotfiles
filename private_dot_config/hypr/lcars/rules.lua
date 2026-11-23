-- ═══════════════════════════════════════════════════════════════════════════
-- WINDOW & LAYER RULES
-- ═══════════════════════════════════════════════════════════════════════════

local function rule(spec) hl.window_rule(spec) end

-- ───────────────────────────────────────────────────────────────────────────
-- FLOATING WINDOWS
-- ───────────────────────────────────────────────────────────────────────────

-- Picture-in-Picture
rule({ match = { title = "^(Picture-in-Picture)$" },
       float = true, size = { 800, 450 }, pin = true, opacity = "0.95" })

-- Firefox PiP specifically
rule({ match = { title = "^(Picture-in-Picture|Firefox)$" },
       float = true, size = { 800, 450 }, pin = true })

-- Common dialogs
for _, class in ipairs({ "pavucontrol", "blueman-manager", "nm-connection-editor" }) do
    rule({ match = { class = "^(" .. class .. ")$" }, float = true })
end
for _, title in ipairs({ "Open File", "Save File", "Open Folder" }) do
    rule({ match = { title = "^(" .. title .. ")$" }, float = true })
end

-- File pickers
rule({ match = { class = "^(xdg-desktop-portal-gtk)$" }, float = true, size = { 1000, 600 } })

-- ───────────────────────────────────────────────────────────────────────────
-- OPACITY RULES (LCARS glassy aesthetic)
-- ───────────────────────────────────────────────────────────────────────────

local opacity = {
    -- Terminals - slight transparency for glassy look
    { "^(kitty)$",                "0.92 0.88" },
    { "^(Alacritty)$",            "0.92 0.88" },
    { "^(foot)$",                 "0.92 0.88" },
    -- Code editors - keep opaque for clarity
    { "^(Code|code-url-handler)$", "1.0" },
    { "^(jetbrains-.*)$",         "1.0" },
    -- File managers - slight transparency
    { "^(thunar|Thunar)$",        "0.94 0.90" },
    { "^(nautilus)$",             "0.94 0.90" },
    { "^(dolphin)$",              "0.94 0.90" },
    -- Browsers - opaque
    { "^(firefox)$",              "1.0" },
    { "^(chromium)$",             "1.0" },
    -- Discord - slight transparency
    { "^(discord)$",              "0.94 0.90" },
    { "^(WebCord)$",              "0.94 0.90" },
}
for _, o in ipairs(opacity) do
    rule({ match = { class = o[1] }, opacity = o[2] })
end

-- ───────────────────────────────────────────────────────────────────────────
-- GAMING RULES (optional - uncomment if needed)
-- ───────────────────────────────────────────────────────────────────────────

-- rule({ match = { class = "^(gamescope)$" }, decorate = false, tile = true, size = { 3440, 1440 }, move = { 0, 0 } })
-- rule({ match = { title = "^(Steam Settings)$" }, float = true })
-- rule({ match = { title = "^(Friends List)$" },   float = true })
-- rule({ match = { title = "^(Steam - News)$" },   float = true })

-- ───────────────────────────────────────────────────────────────────────────
-- LAYER RULES (for overlays like wofi, waybar, etc.)
-- ───────────────────────────────────────────────────────────────────────────

hl.layer_rule({ match = { namespace = "waybar" },        blur = true })
hl.layer_rule({ match = { namespace = "wofi" },          blur = true, ignore_alpha = 1 })
hl.layer_rule({ match = { namespace = "notifications" }, blur = true, ignore_alpha = 1 })
hl.layer_rule({ match = { namespace = "logout_dialog" }, blur = true, ignore_alpha = 1 })

-- ───────────────────────────────────────────────────────────────────────────
-- SPECIAL WINDOW BEHAVIORS
-- ───────────────────────────────────────────────────────────────────────────

-- Firefox: fullscreen internally, but don't tell the client
rule({ match = { class = "^(firefox)$" }, fullscreen_state = "0 2", sync_fullscreen = false })
