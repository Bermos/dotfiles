-- ═══════════════════════════════════════════════════════════════════════════
-- ENVIRONMENT + AUTOSTART
-- ═══════════════════════════════════════════════════════════════════════════

-- ───────────────────────────────────────────────────────────────────────────
-- ENVIRONMENT VARIABLES
-- ───────────────────────────────────────────────────────────────────────────

local env = {
    -- LCARS theme environment
    XCURSOR_SIZE  = "24",
    XCURSOR_THEME = "Adwaita",
    -- GTK_THEME  = "Adwaita-dark",

    -- Qt
    QT_QPA_PLATFORMTHEME                = "qt6ct",
    QT_AUTO_SCREEN_SCALE_FACTOR         = "1",
    QT_WAYLAND_DISABLE_WINDOWDECORATION = "1",

    -- Firefox / Electron / Java / SDL / Clutter on Wayland
    MOZ_ENABLE_WAYLAND           = "1",
    ELECTRON_OZONE_PLATFORM_HINT = "wayland",
    _JAVA_AWT_WM_NONREPARENTING  = "1",
    SDL_VIDEODRIVER              = "wayland",
    CLUTTER_BACKEND              = "wayland",

    -- Hardware acceleration
    LIBVA_DRIVER_NAME = "radeonsi",
    VDPAU_DRIVER      = "radeonsi",

    -- XDG
    XDG_CURRENT_DESKTOP = "Hyprland",
    XDG_SESSION_TYPE    = "wayland",
    XDG_SESSION_DESKTOP = "Hyprland",

    -- Point ssh at the systemd user ssh-agent socket (openssh package)
    SSH_AUTH_SOCK = (os.getenv("XDG_RUNTIME_DIR") or "/run/user/1000") .. "/ssh-agent.socket",
}
for k, v in pairs(env) do
    hl.env(k, v)
end

-- ───────────────────────────────────────────────────────────────────────────
-- AUTOSTART (runs once at Hyprland start, like exec-once)
-- ───────────────────────────────────────────────────────────────────────────

hl.on("hyprland.start", function()
    -- Status bar (LCARS-themed waybar)
    hl.exec_cmd("waybar")

    -- Notification daemon (uncomment when themed)
    -- hl.exec_cmd("dunst")
    -- hl.exec_cmd("mako")

    -- Authentication agent
    hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")

    -- Clipboard manager
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")

    -- Wallpaper / idle (uncomment as needed)
    -- hl.exec_cmd("hyprpaper")
    -- hl.exec_cmd("hypridle")

    -- Tray applets
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("blueman-applet")
    -- hl.exec_cmd("pasystray")

    -- User applications
    -- hl.exec_cmd("discord")
    -- hl.exec_cmd("steam -silent")
end)
