-- ===========================================
-- noctalia-shell.lua — Noctalia shell bindings
-- ===========================================

local mainMod = "SUPER"
local mainMod2 = "SUPER + CTRL"
local menuMod = "Menu"
local altMod = "ALT"
local altMod2 = "ALT + CTRL"

local vars = require("config/variables")
local ipc = "noctalia msg"

-- Shell
hl.bind(mainMod .. " + slash", hl.dsp.exec_cmd(ipc .. " panel-toggle blackbartblues/keymap:panel"))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(ipc .. " panel-toggle wallpaper"))
hl.bind(mainMod2 .. " + W", hl.dsp.exec_cmd(ipc .. " panel-toggle noctalia/wallhaven:browser"))

hl.bind(menuMod .. " + M", hl.dsp.exec_cmd(ipc .. " settings-open"))
hl.bind(menuMod .. " + O", hl.dsp.exec_cmd(vars.autohidebar .. " topbar toggle"))
hl.bind(menuMod .. " + P", hl.dsp.exec_cmd(ipc .. " panel-toggle session"))
hl.bind(menuMod .. " + period", hl.dsp.exec_cmd(ipc .. " panel-toggle control-center"))
-- hl.bind(menuMod .. " + comma", hl.dsp.exec_cmd("snappy-switcher next --mod menu"))

hl.bind("mouse:274", hl.dsp.exec_cmd(ipc .. " panel-toggle tray-drawer"))

-- ===========================================
-- Vicinae bindings
-- ===========================================

hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("vicinae toggle"))
-- hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("vicinae 'vicinae://launch/browser-extension/browse-tabs'"))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("vicinae 'vicinae://launch/@brpaz/store.vicinae.brotab/tabs-list'"))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("vicinae 'vicinae://launch/clipboard/history?toggle=true'"))
hl.bind(mainMod .. " + G", hl.dsp.exec_cmd("vicinae 'vicinae://launch/@Keyruu/store.raycast.zen-browser/new-tab'"))
hl.bind(
	mainMod2 .. " + E",
	hl.dsp.exec_cmd("vicinae 'vicinae://launch/@thomas/store.raycast.downloads-manager/show-latest-download'")
)

hl.bind(menuMod .. " + L", hl.dsp.exec_cmd("vicinae toggle"))
hl.bind(menuMod .. " + K", hl.dsp.exec_cmd("vicinae 'vicinae://launch/clipboard/history?toggle=true'"))
