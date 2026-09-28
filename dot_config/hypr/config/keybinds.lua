-- keybinds.lua — Global keybindings
-- Category headers: `-- N. Name` (keymap plugin reads these)
-- Descriptions: required on every hl.bind line for keymap display

local S = "SUPER"
local SC = "SUPER + CTRL"
local SS = "SUPER + SHIFT"
local A = "ALT"
local M = "Menu"
local v = require("config/variables")

-- ============================================================
-- 1. Applications
-- ============================================================

hl.bind(S .. " + RETURN", hl.dsp.exec_cmd(v.terminal), { description = "Open terminal" })
hl.bind(S .. " + E", hl.dsp.exec_cmd(v.filemanager), { description = "Open file manager" })
hl.bind(S .. " + B", hl.dsp.exec_cmd(v.browser), { description = "Open browser" })
hl.bind(S .. " + T", hl.dsp.exec_cmd(v.telegram), { description = "Open Telegram" })
hl.bind(S .. " + I", hl.dsp.exec_cmd("foot wiremix"), { description = "Wiremix mixer" })
hl.bind(S .. " + V", hl.dsp.exec_cmd(v.vpn), { description = "Open VPN" })
hl.bind(S .. " + B", hl.dsp.exec_cmd(v.bible), { description = "Open Bible" })

-- ============================================================
-- 2. Session / System
-- ============================================================

hl.bind(A .. " + Space", hl.dsp.exec_cmd("hyprxkb correct"), { description = "Fix keyboard layout" })
hl.bind("switch:[Lid Switch]", hl.dsp.exec_cmd("notify-send lid"), { locked = true, description = "Lid switch" })

-- Right hand
hl.bind(M .. " + KP_Home", hl.dsp.exit(), { description = "Exit session" })

-- ============================================================
-- 3. Screenshots / Screencasts
-- ============================================================

hl.bind(S .. " + S", hl.dsp.exec_cmd(v.scr_area), { description = "Screenshot area" })
hl.bind("PAUSE", hl.dsp.exec_cmd(v.scr_full), { description = "Screenshot fullscreen" })
hl.bind("SHIFT + PRINT", hl.dsp.exec_cmd(v.record .. " area"), { description = "Record area" })
hl.bind("PRINT", hl.dsp.exec_cmd(v.record .. " toggle"), { description = "Record toggle" })

-- ============================================================
-- 4. Window Actions
-- ============================================================

hl.bind(S .. " + Q", hl.dsp.window.close(), { description = "Close window" })
hl.bind(SC .. " + Q", hl.dsp.window.kill(), { description = "Kill window" })
hl.bind(S .. " + F", hl.dsp.window.fullscreen(), { description = "Fullscreen" })
hl.bind(SC .. " + F", hl.dsp.exec_cmd(v.float_toggle), { description = "Toggle floating" })
hl.bind(S .. " + P", hl.dsp.window.pseudo(), { description = "Pseudo tiling" })

-- Right hand
hl.bind(M .. " + bracketleft", hl.dsp.window.close(), { description = "Close window" })

-- ============================================================
-- 5. Window Focus
-- ============================================================

for _, p in ipairs({
	{ "Left", "l" },
	{ "Right", "r" },
	{ "Up", "u" },
	{ "Down", "d" },
	{ "H", "l" },
	{ "L", "r" },
	{ "K", "u" },
	{ "J", "d" },
}) do
	hl.bind(S .. " + " .. p[1], hl.dsp.focus({ direction = p[2] }), { description = "Focus " .. p[1]:lower() })
end

-- ============================================================
-- 6. Window Resize
-- ============================================================

for _, p in ipairs({
	{ "Left", -50, 0 },
	{ "Right", 50, 0 },
	{ "Up", 0, -50 },
	{ "Down", 0, 50 },
	{ "H", -50, 0 },
	{ "L", 50, 0 },
	{ "K", 0, -50 },
	{ "J", 0, 50 },
}) do
	hl.bind(
		SC .. " + " .. p[1],
		hl.dsp.window.resize({ x = p[2], y = p[3], relative = true }),
		{ repeating = true, description = "Resize " .. p[1] }
	)
end

-- ============================================================
-- 7. Window Swap
-- ============================================================

for _, p in ipairs({
	{ "Left", "l" },
	{ "Right", "r" },
	{ "Up", "u" },
	{ "Down", "d" },
	{ "H", "l" },
	{ "L", "r" },
	{ "K", "u" },
	{ "J", "d" },
}) do
	hl.bind(
		SS .. " + " .. p[1],
		hl.dsp.window.move({ direction = p[2], swap = true }),
		{ description = "Swap " .. p[1]:lower() }
	)
end

-- ============================================================
-- 8. Window Cycling
-- ============================================================

hl.bind("ALT + Tab", function()
	hl.dispatch(hl.dsp.window.cycle_next())
	hl.dispatch(hl.dsp.window.bring_to_top())
end, { description = "Cycle next window" })
hl.bind("ALT + SHIFT + Tab", hl.dsp.window.cycle_next({ prev = true }), { description = "Cycle previous window" })

-- ============================================================
-- 9. Groups
-- ============================================================

hl.bind(SC .. " + G", hl.dsp.group.toggle(), { description = "Toggle group" })
hl.bind(SS .. " + Tab", hl.dsp.group.next(), { description = "Next group tab" })

-- ============================================================
-- 10. Layout
-- ============================================================

hl.bind(S .. " + backslash", hl.dsp.exec_cmd(v.layout_toggle), { description = "Toggle layout" })
hl.bind(S .. " + F5", hl.dsp.layout("rotatesplit"), { description = "Rotate split" })
hl.bind(S .. " + F6", hl.dsp.layout("togglesplit"), { description = "Toggle split" })

-- Scrolling layout
hl.bind(S .. " + bracketleft", hl.dsp.layout("move -col"), { description = "Move column left" })
hl.bind(S .. " + bracketright", hl.dsp.layout("move +col"), { description = "Move column right" })
hl.bind(SS .. " + bracketleft", hl.dsp.layout("consume"), { description = "Consume column" })
hl.bind(SS .. " + bracketright", hl.dsp.layout("expel"), { description = "Expel column" })
hl.bind(SC .. " + bracketleft", hl.dsp.layout("colresize -0.1"), { description = "Shrink column" })
hl.bind(SC .. " + bracketright", hl.dsp.layout("colresize +0.1"), { description = "Grow column" })

-- ============================================================
-- 11. Workspaces
-- ============================================================

for i = 1, 9 do
	hl.bind(S .. " + " .. i, hl.dsp.focus({ workspace = i }), { description = "Workspace " .. i })
end
hl.bind(S .. " + 0", hl.dsp.focus({ workspace = 10 }), { description = "Workspace 10" })

for i = 1, 9 do
	hl.bind(SC .. " + " .. i, hl.dsp.window.move({ workspace = i }), { description = "Move to workspace " .. i })
end
hl.bind(SC .. " + 0", hl.dsp.window.move({ workspace = 10 }), { description = "Move to workspace 10" })
hl.bind(SC .. " + F6", hl.dsp.window.move({ workspace = "special" }), { description = "Move to special" })

-- Workspace navigation
hl.bind(S .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }), { description = "Next workspace" })
hl.bind(S .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }), { description = "Previous workspace" })
hl.bind(S .. " + F3", hl.dsp.focus({ workspace = "emptyn" }), { description = "First empty workspace" })
-- hl.bind(S .. " + F4", hl.dsp.focus({ workspace = "previous" }), { description = "Previous workspace" })

-- Right hand
hl.bind(M .. " + apostrophe", hl.dsp.focus({ workspace = "e+1" }), { description = "Next workspace" })
hl.bind(M .. " + semicolon", hl.dsp.focus({ workspace = "e-1" }), { description = "Previous workspace" })
hl.bind(M .. " + bracketright", hl.dsp.focus({ workspace = "emptyn" }), { description = "First empty workspace" })

-- ============================================================
-- 12. Special Workspaces
-- ============================================================

-- hl.bind(S .. " + F5", hl.dsp.workspace.toggle_special("terminal"), { description = "Toggle terminal workspace" })
hl.bind(S .. " + F6", hl.dsp.workspace.toggle_special(), { description = "Toggle special workspace" })

-- ============================================================
-- 13. Media
-- ============================================================

hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true, description = "Next track" })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true, description = "Play / Pause" })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true, description = "Play / Pause" })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true, description = "Previous track" })

-- ============================================================
-- 14. Volume
-- ============================================================

hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_SINK@ 2%+"),
	{ locked = true, description = "Volume up" }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_SINK@ 2%-"),
	{ locked = true, description = "Volume down" }
)
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(v.audioctl .. " mute"), { locked = true, description = "Mute toggle" })
hl.bind(
	"SHIFT + XF86AudioRaiseVolume",
	hl.dsp.exec_cmd(v.audioctl .. " group 1 2"),
	{ locked = true, description = "Group audio sinks" }
)
hl.bind(
	"SHIFT + XF86AudioLowerVolume",
	hl.dsp.exec_cmd(v.audioctl .. " ungroup"),
	{ locked = true, description = "Ungroup audio sinks" }
)
hl.bind(
	"SHIFT + XF86AudioMute",
	hl.dsp.exec_cmd(v.audioctl .. " sink-next"),
	{ locked = true, description = "Next audio sink" }
)

-- ============================================================
-- 15. Brightness
-- ============================================================

-- Right hand
hl.bind(M .. " + F6", hl.dsp.exec_cmd(v.backlightctl .. " up"), { locked = true, description = "Brightness up" })
hl.bind(M .. " + F5", hl.dsp.exec_cmd(v.backlightctl .. " down"), { locked = true, description = "Brightness down" })
hl.bind(M .. " + F7", hl.dsp.exec_cmd(v.backlightctl .. " saver"), { locked = true, description = "Brightness saver" })

hl.bind(
	"XF86MonBrightnessUp",
	hl.dsp.exec_cmd(v.backlightctl .. " up"),
	{ locked = true, description = "Brightness up" }
)
hl.bind(
	"XF86MonBrightnessDown",
	hl.dsp.exec_cmd(v.backlightctl .. " down"),
	{ locked = true, description = "Brightness down" }
)
hl.bind("XF86ScreenSaver", hl.dsp.exec_cmd(v.backlightctl .. " saver"), { locked = true, description = "Screen Saver" })
