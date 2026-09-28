-- ===========================================
-- pypr.lua - Pyprland Keybindings
-- ===========================================

local S = "SUPER"
local SC = "SUPER + CTRL"
local SS = "SUPER + SHIFT"
local pypr = "pypr-client"
local home = os.getenv("HOME")

-- ===========================================
-- Scratchpads
-- ===========================================

hl.bind(SC .. " + Return", hl.dsp.exec_cmd(pypr .. " toggle term"), { description = "Toggle scratchpad terminal" })
hl.bind(SS .. " + Return", hl.dsp.exec_cmd(pypr .. " toggle volume"), { description = "Toggle scratchpad volume" })
hl.bind(SS .. " + E", hl.dsp.exec_cmd(pypr .. " toggle files"), { description = "Toggle scratchpad files" })
hl.bind(SS .. " + C", hl.dsp.exec_cmd(pypr .. " toggle btop"), { description = "Toggle scratchpad btop" })

-- ===========================================
-- Expose (show all windows on current workspace)
-- ===========================================

hl.bind(SS .. " + A", hl.dsp.exec_cmd(pypr .. " expose"), { description = "Expose all windows" })

-- ===========================================
-- Magnify (zoom)
-- ===========================================

hl.bind(S .. " + Z", hl.dsp.exec_cmd(pypr .. " zoom ++0.5"), { description = "Zoom in" })
hl.bind(SS .. " + Z", hl.dsp.exec_cmd(pypr .. " zoom"), { description = "Reset zoom" })

-- ===========================================
-- Layout Center (one big window centered, rest tiled)
-- ===========================================

hl.bind(S .. " + Escape", hl.dsp.exec_cmd(pypr .. " layout_center toggle"), { description = "Toggle layout center" })
hl.bind(S .. " + F1", hl.dsp.exec_cmd(pypr .. " layout_center prev"), { description = "Layout center prev" })
hl.bind(S .. " + F2", hl.dsp.exec_cmd(pypr .. " layout_center next"), { description = "Layout center next" })

-- ===========================================
-- Toggle Special (move window to/from special workspace)
-- ===========================================

hl.bind(S .. " + N", hl.dsp.exec_cmd(pypr .. " toggle_special stash"), { description = "Move window to stash" })
hl.bind(SC .. " + N", hl.dsp.exec_cmd("togglespecialworkspace stash"), { description = "Toggle stash workspace" })

-- ===========================================
-- Stash (pinned floating overlays)
-- ===========================================

hl.bind(SS .. " + S", hl.dsp.exec_cmd(pypr .. " stash_toggle S"), { description = "Toggle stash S" })
hl.bind(SC .. " + S", hl.dsp.exec_cmd(pypr .. " stash_send S"), { description = "Send to stash S" })

-- ===========================================
-- PiP Toggle (mpv/vlc/haruna → small floating corner)
-- ===========================================

hl.bind(S .. " + X", hl.dsp.exec_cmd(home .. "/bin/others/pip-toggle.sh"), { description = "Toggle PiP mode" })
