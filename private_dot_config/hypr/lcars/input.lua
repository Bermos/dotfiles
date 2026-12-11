-- ═══════════════════════════════════════════════════════════════════════════
-- INPUT DEVICE CONFIGURATION
-- ═══════════════════════════════════════════════════════════════════════════

hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "intl",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",

        -- Turn Num Lock on whenever a keyboard is (re)detected, e.g. after resume
        numlock_by_default = true,

        follow_mouse                = 1,
        mouse_refocus               = true,
        float_switch_override_focus = 1,

        sensitivity    = 0.5, -- -1.0 to 1.0, 0 means no modification
        accel_profile  = "adaptive",
        force_no_accel = false,

        touchpad = {
            natural_scroll       = true,
            disable_while_typing = true,
            tap_to_click         = true,
            drag_lock            = false,
            tap_and_drag         = true,
        },

        tablet = {
            output = "",
        },
    },

    cursor = {
        no_hardware_cursors      = false,
        no_break_fs_vrr          = false,
        min_refresh_rate         = 24,
        hotspot_padding          = 1,
        inactive_timeout         = 0,
        no_warps                 = false,
        persistent_warps         = false,
        warp_on_change_workspace = false,
        default_monitor          = "",
        zoom_factor              = 1.0,
        zoom_rigid               = false,
        enable_hyprcursor        = true,
    },

    binds = {
        pass_mouse_when_bound       = false,
        scroll_event_delay          = 300,
        workspace_back_and_forth    = false,
        allow_workspace_cycles      = false,
        workspace_center_on         = 0,
        focus_preferred_method      = 0,
        ignore_group_lock           = false,
        movefocus_cycles_fullscreen = true,
        drag_threshold              = 10, -- for the click-to-float bind in keybinds.lua
    },
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
