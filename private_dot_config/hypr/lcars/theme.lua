-- ═══════════════════════════════════════════════════════════════════════════
-- LCARS ENTERPRISE-E INSPIRED THEME
-- Glassy, dark, blue-cyan aesthetic with red warnings only
-- (migrated from theme.conf for Hyprland 0.57+ Lua config)
-- ═══════════════════════════════════════════════════════════════════════════

local lcars_gradient = { colors = { "rgba(4a9effee)", "rgba(5ad8e6ee)" }, angle = 45 }

hl.config({
    debug = {
        vfr = true, -- variable frame rate: skip redraws when nothing changed
    },

    general = {
        gaps_in     = 6,
        gaps_out    = 12,
        border_size = 2,

        -- LCARS border colors (blue-cyan gradient for active, dim for inactive)
        col = {
            active_border   = lcars_gradient,
            inactive_border = "rgba(50648c66)",
        },

        layout                  = "dwindle",
        resize_on_border        = true,
        extend_border_grab_area = 10,
        hover_icon_on_border    = true,
    },

    decoration = {
        rounding = 10,

        -- Glassy blur effect (LCARS aesthetic)
        blur = {
            enabled            = true,
            size               = 8,
            passes             = 3,
            new_optimizations  = true,
            xray               = false,
            ignore_opacity     = false,
            noise              = 0.02,
            contrast           = 0.95,
            brightness         = 0.85,
            vibrancy           = 0.2,
            vibrancy_darkness  = 0.2,
            popups             = true,
            popups_ignorealpha = 0.6,
        },

        -- Dim inactive windows slightly
        dim_inactive = true,
        dim_strength = 0.08,
        dim_special  = 0.3,
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split       = true,
        smart_split          = false,
        smart_resizing       = true,
        special_scale_factor = 0.95,
    },

    master = {
        new_status     = "master",
        new_on_top     = false,
        mfact          = 0.55,
        orientation    = "left",
        smart_resizing = true,
        drop_at_cursor = true,
    },

    misc = {
        disable_hyprland_logo    = true,
        disable_splash_rendering = true,
        force_default_wallpaper  = 0,

        -- LCARS aesthetic preferences
        background_color = "rgb(0f1117)",

        -- VRR (variable refresh rate) is set per host in monitors.lua.tmpl

        -- Mouse settings
        mouse_move_enables_dpms    = true,
        key_press_enables_dpms     = true,
        mouse_move_focuses_monitor = true,

        -- Focus behavior
        focus_on_activate            = true,
        animate_manual_resizes       = true,
        animate_mouse_windowdragging = true,

        -- Window swallowing
        enable_swallow = false,
        swallow_regex  = "^(kitty|Alacritty)$",
    },

    -- Group (tabbed/stacked) styling - LCARS colors
    group = {
        col = {
            border_active          = lcars_gradient,
            border_inactive        = "rgba(50648c66)",
            border_locked_active   = "rgba(9580ffee)",
            border_locked_inactive = "rgba(6a4a8c66)",
        },
        groupbar = {
            font_family = "JetBrainsMono Nerd Font",
            font_size   = 11,
            height      = 16,
            text_color  = "rgb(e8edf5)",
            col = {
                active          = "rgba(233c5fee)",
                inactive        = "rgba(354d6599)",
                locked_active   = "rgba(9580ffee)",
                locked_inactive = "rgba(6a4a8c66)",
            },
        },
    },

    -- XWayland scaling for crisp rendering on high-res ultrawide
    xwayland = {
        force_zero_scaling = true,
    },
})

-- LCARS-style smooth, deliberate animations
hl.curve("lcars",      { type = "bezier", points = { {0.25, 0.1}, {0.25, 1.0} } })
hl.curve("lcars_fast", { type = "bezier", points = { {0.4, 0.0},  {0.2, 1.0}  } })
hl.curve("lcars_slow", { type = "bezier", points = { {0.2, 0.0},  {0.1, 1.0}  } })

hl.animation({ leaf = "windows",          enabled = true, speed = 5,  bezier = "lcars",      style = "slide" })
hl.animation({ leaf = "windowsIn",        enabled = true, speed = 5,  bezier = "lcars",      style = "slide" })
hl.animation({ leaf = "windowsOut",       enabled = true, speed = 4,  bezier = "lcars_fast", style = "slide" })
hl.animation({ leaf = "windowsMove",      enabled = true, speed = 4,  bezier = "lcars" })
hl.animation({ leaf = "border",           enabled = true, speed = 8,  bezier = "lcars" })
hl.animation({ leaf = "borderangle",      enabled = true, speed = 80, bezier = "lcars_slow", style = "loop" })
hl.animation({ leaf = "fade",             enabled = true, speed = 5,  bezier = "lcars" })
hl.animation({ leaf = "fadeIn",           enabled = true, speed = 5,  bezier = "lcars" })
hl.animation({ leaf = "fadeOut",          enabled = true, speed = 4,  bezier = "lcars_fast" })
hl.animation({ leaf = "fadeSwitch",       enabled = true, speed = 4,  bezier = "lcars" })
hl.animation({ leaf = "fadeShadow",       enabled = true, speed = 4,  bezier = "lcars" })
hl.animation({ leaf = "fadeDim",          enabled = true, speed = 4,  bezier = "lcars" })
hl.animation({ leaf = "workspaces",       enabled = true, speed = 4,  bezier = "lcars",      style = "slide" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 4,  bezier = "lcars",      style = "slidevert" })
