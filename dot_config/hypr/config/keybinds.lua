-- ===========================================
-- keybinds.lua - Global Keybindings
-- ===========================================

local mainMod = "SUPER"
local Mainmod2 = "SUPER + CTRL"
local altMod = "ALT"
local altMod2 = "ALT + CTRL"
local menuMod = "Menu"
local vars = require("config/variables")

-- ===========================================
-- Apps
-- ===========================================
-- 1. Apps
hl.bind("SUPER + RETURN", hl.dsp.exec_cmd(vars.terminal), { description = "Open terminal" })
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(vars.filemanager), { description = "Open files" })
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(vars.browser), { description = "Open browser" })
hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(vars.telegram), { description = "Open telegram" })
hl.bind(mainMod .. " + I", hl.dsp.exec_cmd("foot wiremix"))
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(vars.vpn))

hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(vars.bible))

-- ===========================================
-- Session / System
-- ===========================================

hl.bind(menuMod .. " + KP_Home", hl.dsp.exit())

hl.bind("switch:on:Lid Switch", hl.dsp.exec_cmd("systemctl poweroff"), { locked = true })

-- ===========================================
-- Screenshots / Screencasts
-- ===========================================

hl.bind(altMod .. " + S", hl.dsp.exec_cmd(vars.scr_area))
hl.bind(altMod2 .. " + S", hl.dsp.exec_cmd(vars.scr_full))
hl.bind("PRINT", hl.dsp.exec_cmd(vars.rec .. " toggle"))
hl.bind("SHIFT + PRINT", hl.dsp.exec_cmd(vars.rec .. " area"))

-- ===========================================
-- Window Actions
-- ===========================================

hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(menuMod .. " + bracketleft", hl.dsp.window.close())
hl.bind(Mainmod2 .. " + Q", hl.dsp.window.kill())

hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
hl.bind(Mainmod2 .. " + F", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())

-- ===========================================
-- Window Focus
-- ===========================================

hl.bind(mainMod .. " + Left", hl.dsp.focus({ direction = "l" }))
hl.bind(mainMod .. " + Right", hl.dsp.focus({ direction = "r" }))
hl.bind(mainMod .. " + Up", hl.dsp.focus({ direction = "u" }))
hl.bind(mainMod .. " + Down", hl.dsp.focus({ direction = "d" }))

hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "l" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "r" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "u" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "d" }))

-- ===========================================
-- Window Resize
-- ===========================================

hl.bind(Mainmod2 .. " + Left", hl.dsp.window.resize({ x = -50, y = 0, relative = true }), { repeating = true })

hl.bind(Mainmod2 .. " + Right", hl.dsp.window.resize({ x = 50, y = 0, relative = true }), { repeating = true })

hl.bind(Mainmod2 .. " + Up", hl.dsp.window.resize({ x = 0, y = -50, relative = true }), { repeating = true })

hl.bind(Mainmod2 .. " + Down", hl.dsp.window.resize({ x = 0, y = 50, relative = true }), { repeating = true })

hl.bind(Mainmod2 .. " + H", hl.dsp.window.resize({ x = -50, y = 0, relative = true }), { repeating = true })

hl.bind(Mainmod2 .. " + L", hl.dsp.window.resize({ x = 50, y = 0, relative = true }), { repeating = true })

hl.bind(Mainmod2 .. " + K", hl.dsp.window.resize({ x = 0, y = -50, relative = true }), { repeating = true })

hl.bind(Mainmod2 .. " + J", hl.dsp.window.resize({ x = 0, y = 50, relative = true }), { repeating = true })

-- ===========================================
-- Window Swap
-- ===========================================

hl.bind(mainMod .. " + SHIFT + Left", hl.dsp.window.move({ direction = "l", swap = true }))

hl.bind(mainMod .. " + SHIFT + Right", hl.dsp.window.move({ direction = "r", swap = true }))

hl.bind(mainMod .. " + SHIFT + Up", hl.dsp.window.move({ direction = "u", swap = true }))

hl.bind(mainMod .. " + SHIFT + Down", hl.dsp.window.move({ direction = "d", swap = true }))

hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "l", swap = true }))

hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "r", swap = true }))

hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "u", swap = true }))

hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "d", swap = true }))

-- ===========================================
-- Window Cycling
-- ===========================================

hl.bind("ALT + Tab", hl.dsp.window.cycle_next())
hl.bind("ALT + SHIFT + Tab", hl.dsp.window.cycle_next({ prev = true }))
-- hl.bind(mainMod .. " + Tab", hl.dsp.exec_cmd("snappy-switcher next --mod super"))

-- ===========================================
-- Groups
-- ===========================================

hl.bind(Mainmod2 .. " + G", hl.dsp.group.toggle())
hl.bind(mainMod .. " + SHIFT + Tab", hl.dsp.group.next())

-- ===========================================
-- Layout Control
-- ===========================================

hl.bind(mainMod .. " + F5", hl.dsp.layout("rotatesplit"))
hl.bind(mainMod .. " + F6", hl.dsp.layout("togglesplit"))

-- Scrolling layout
hl.bind(mainMod .. " + bracketleft", hl.dsp.layout("move -col"))
hl.bind(mainMod .. " + bracketright", hl.dsp.layout("move +col"))

hl.bind(mainMod .. " + SHIFT + bracketleft", hl.dsp.layout("consume"))
hl.bind(mainMod .. " + SHIFT + bracketright", hl.dsp.layout("expel"))

hl.bind(Mainmod2 .. " + bracketleft", hl.dsp.layout("colresize -0.1"))
hl.bind(Mainmod2 .. " + bracketright", hl.dsp.layout("colresize +0.1"))

-- ===========================================
-- Workspaces
-- ===========================================

-- Switch workspace
for i = 1, 9 do
	hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }))
end

hl.bind(mainMod .. " + 0", hl.dsp.focus({ workspace = 10 }))

-- Move window to workspace
for i = 1, 9 do
	hl.bind(altMod2 .. " + " .. i, hl.dsp.window.move({ workspace = i }))
end

hl.bind(altMod2 .. " + 0", hl.dsp.window.move({ workspace = 10 }))

-- Workspace navigation
hl.bind(mainMod .. " + F1", hl.dsp.focus({ workspace = "previous" }))
hl.bind(menuMod .. " + apostrophe", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(menuMod .. " + semicolon", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(menuMod .. " + bracketright", hl.dsp.focus({ workspace = "emptyn" }))

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

hl.bind(mainMod .. " + F2", hl.dsp.focus({ workspace = "emptyn" }))

-- ===========================================
-- Special Workspaces
-- ===========================================

-- empty special
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))

-- terminal special
hl.bind(mainMod .. " + F3", hl.dsp.workspace.toggle_special("terminal"))

-- ===========================================
-- Media Controls
-- ===========================================

hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })

hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })

hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })

hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- ===========================================
-- Volume
-- ===========================================

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_SINK@ 2%+"))

hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_SINK@ 2%-"))

hl.bind("XF86AudioMute", hl.dsp.exec_cmd(vars.audioctl .. " mute"))

-- Sink Management
hl.bind("SHIFT + XF86AudioRaiseVolume", hl.dsp.exec_cmd(vars.audioctl .. " group 1 2"))

hl.bind("SHIFT + XF86AudioLowerVolume", hl.dsp.exec_cmd(vars.audioctl .. " ungroup"))

hl.bind("SHIFT + XF86AudioMute", hl.dsp.exec_cmd(vars.audioctl .. " sink-next"))

-- ===========================================
-- Brightness
-- ===========================================

-- hl.bind("XF86WWW", hl.dsp.exec_cmd(vars.backlightctl .. " up"))
--
-- hl.bind("XF86Mail", hl.dsp.exec_cmd(vars.backlightctl .. " down"))
--
-- hl.bind("XF86ScreenSaver", hl.dsp.exec_cmd(vars.backlightctl .. " saver"))

hl.bind(menuMod .. " + F6", hl.dsp.exec_cmd(vars.backlightctl .. " up"))

hl.bind(menuMod .. " + F5", hl.dsp.exec_cmd(vars.backlightctl .. " down"))

hl.bind(menuMod .. " + F7", hl.dsp.exec_cmd(vars.backlightctl .. " saver"))

-- ===========================================
-- Plugins
-- ===========================================

-- hl.bind("SUPER + l", function()
-- 	hl.plugin.scrolloverview.overview("toggle")
-- end)
