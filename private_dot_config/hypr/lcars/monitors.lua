-- ═══════════════════════════════════════════════════════════════════════════
-- MONITOR CONFIGURATION
-- ═══════════════════════════════════════════════════════════════════════════

-- 32:9 ultrawide monitor setup - adjust model/resolution as needed
hl.monitor({ output = "DP-3", mode = "5120x1440@120", position = "auto", scale = 1 })

-- Alternative: Split the ultrawide virtually for gaming
-- Left zone: 3440x1440 (main gaming area)
-- Right zone: 1680x1440 (for Discord, browser, etc.)
-- Uncomment to use:
-- hl.monitor({ output = "", mode = "3440x1440@120", position = "0x0",    scale = 1 })
-- hl.monitor({ output = "", mode = "1680x1440@120", position = "3440x0", scale = 1 })

-- Fallback for any unspecified monitors
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
