-- colors = require("capsule_colors")
-- ===========================================
-- hyprland.lua — main
-- ===========================================

-- Monitor Settings
require("config/monitors")

-- Environment variables
require("config/env")

-- Autostart
require("config/execs")

-- Variables
require("config/variables")

-- Animations
-- require("animations/noanim")

-- Appearance
require("config/appearance")

-- Windows Rules
require("config/windows")

-- Layers Rules
require("config/layers")

-- Workspace Rules
require("config/workspaces")

-- Plugins
require("config/plugins")

-- Keybindings
require("config/keybinds")

-- Pyprland Keybindings (native, see config/wm.lua)
require("config/wm")

-- Gestures
require("config/gestures")

-- Input Settings
require("config/input")

-- Miscellanious
require("config/misc")

-- Shell Keybindings
require("config/shell-default")
-- require("config/modular-shell")

-- Added by Hyprland Settings (Noctalia plugin): loads the file its panel writes.
-- Move it up if a later block here must win over the panel.
-- require("hyprland-settings")

-- For Capsule Color templates
-- require("capsule").apply_theme()

-- DMS Include Configs
require("dms.cursor")
require("dms.binds")
require("dms.binds-user")

-- For Noctalia Color templates

-- For DCH Color templates
require("dch").apply_theme()

require("dms.outputs")

require("dms.input")

-- >>> Hyprland Animations <<<
pcall(function()
	dofile(os.getenv("HOME") .. "/.config/hypr/animations/active.lua")
end)
-- <<< Hyprland Animations <<<
require("dms.windowrules")

-- Hyprland Visual Editor (Noctalia plugin) used to be appended here by its
-- service and overrode every animation preset. The plugin is removed; the
-- vicinae hypr preset is the last animation writer again.

