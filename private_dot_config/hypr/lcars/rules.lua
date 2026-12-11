-- ═══════════════════════════════════════════════════════════════════════════
-- WINDOW & LAYER RULES
-- ═══════════════════════════════════════════════════════════════════════════

local function rule(spec) hl.window_rule(spec) end

-- ───────────────────────────────────────────────────────────────────────────
-- FLOATING WINDOWS
-- ───────────────────────────────────────────────────────────────────────────

-- Picture-in-Picture (Firefox)
rule({
    name  = "pip",
    match = {
        class         = "^(firefox)$",
        title         = "^(Picture-in-Picture)$",
        initial_class = "^(firefox)$",
        initial_title = "^(Picture-in-Picture)$",
    },
    float   = true,
    size    = "800 450",
    pin     = true,
    opacity = 0.95,
})

-- Firefox sets the PiP title after the window opens, so the rule above can miss
-- it. Re-apply float/size/pin whenever the window opens or its title changes.
local function float_firefox_pip(window)
    if window == nil or window.class ~= "firefox" or window.title ~= "Picture-in-Picture" then
        return
    end

    if not window.floating then
        hl.dispatch(hl.dsp.window.float({ action = "set", value = true, window = window }))
    end

    hl.dispatch(hl.dsp.window.resize({ x = 800, y = 450, exact = true, window = window }))

    if not window.pinned then
        hl.dispatch(hl.dsp.window.pin({ window = window }))
    end
end

hl.on("window.open", float_firefox_pip)
hl.on("window.title", float_firefox_pip)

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

-- World of Warcraft: same fake-fullscreen behaviour
rule({ match = { class = "^(World of Warcraft)$" }, sync_fullscreen = false })

-- Steam/Wine game windows (required for Battle.net and WoW under Wine)
rule({
    name           = "steam-app-rules",
    match          = { class = "steam_app_default" },
    float          = true,
    immediate      = true,
    fullscreen     = true,
    suppress_event = "fullscreen",
})

-- Kerbal Space Program (windowed, tiled beside the ksp-api dashboard)
rule({
    name    = "ksp",
    match   = { class = "^(KSP\\.x86_64)$" },
    tile    = true,
    opacity = "1.0",
    workspace = "4",
})

-- Suppress maximize requests (recommended default)
rule({ name = "suppress-maximize", match = { class = ".*" }, suppress_event = "maximize" })

-- Fix XWayland drag issues
rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})
