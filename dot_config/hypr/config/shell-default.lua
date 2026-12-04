-- shell-default.lua — Shell & launcher keybindings

local S = "SUPER"
local SC = "SUPER + CTRL"
local M = "Menu"
local A = "ALT"
local ipc = "noctalia msg"
local v = require("config/variables")

-- ================
-- 16. Noctalia ===
-- ================

hl.bind(SC .. " + D", hl.dsp.exec_cmd(ipc .. " panel-toggle launcher"), { description = "Noctalia Launcher" })

hl.bind(
	S .. " + slash",
	hl.dsp.exec_cmd(ipc .. " panel-toggle blackbartblues/keymap:panel"),
	{ description = "Noctalia Keymap Panel" }
)
-- hl.bind(
-- 	S .. " + W",
-- 	hl.dsp.exec_cmd(ipc .. " panel-toggle ashur-d/wallpaper-widget:hub"),
-- 	{ description = "Noctalia Wallpaper Picker" }
-- )
hl.bind(S .. " + W", hl.dsp.exec_cmd("skwd-wall-v2 toggle"), { description = "Skwd Wallpaper Picker" })

-- hl.bind(
-- 	SC .. " + W",
-- 	hl.dsp.exec_cmd(ipc .. " panel-toggle noctalia/wallhaven:browser"),
-- 	{ description = "Noctalia Wallhaven Browser" }
-- )
hl.bind(
	S .. " + PRINT",
	hl.dsp.exec_cmd(ipc .. " plugin alexander/screen-toolkit:service all toggle"),
	{ description = "Noctalia Screen Toolkit" }
)

hl.bind(A .. " + grave", hl.dsp.exec_cmd(ipc .. " window-switcher"), { description = "Noctalia Screen Toolkit" })

-- Right hand
-- hl.bind(M .. " + M", hl.dsp.exec_cmd(ipc .. " settings-open"), { description = "Noctalia Settings" })
-- hl.bind(M .. " + P", hl.dsp.exec_cmd(ipc .. " panel-toggle session"), { description = "Noctalia Session Menu" })
-- hl.bind(
-- 	M .. " + period",
-- 	hl.dsp.exec_cmd(ipc .. " panel-toggle control-center"),
-- 	{ description = "Noctalia Control Center" }
-- )
hl.bind("mouse:274", hl.dsp.exec_cmd(ipc .. " panel-toggle tray-drawer"), { description = "Noctalia Tray Drawer" })

-- ===============
-- 17. Vicinae ===
-- ===============

hl.bind(S .. " + D", hl.dsp.exec_cmd("vicinae toggle"), { description = "Vicinae Toggle" })
hl.bind(
	S .. " + C",
	hl.dsp.exec_cmd("vicinae 'vicinae://launch/clipboard/history?toggle=true'"),
	{ description = "Vicinae Clipboard" }
)
hl.bind(
	S .. " + G",
	hl.dsp.exec_cmd("vicinae 'vicinae://launch/@Keyruu/store.raycast.zen-browser/new-tab'"),
	{ description = "Vicinae New Tab" }
)
hl.bind(
	SC .. " + E",
	hl.dsp.exec_cmd("vicinae 'vicinae://launch/@black/downloads-manager/show-latest-download'"),
	{ description = "Vicinae Latest Download" }
)

-- Right hand
-- hl.bind(
-- 	M .. " + K",
-- 	hl.dsp.exec_cmd("vicinae 'vicinae://launch/@black/player-pilot/player-pilot'"),
-- 	{ description = "Vicinae Player Pilot" }
-- )
-- hl.bind(M .. " + L", hl.dsp.exec_cmd("vicinae toggle"), { description = "Vicinae Toggle" })
