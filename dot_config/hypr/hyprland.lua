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

-- Pyprland Keybindings
require("config/pypr")

-- Gestures
require("config/gestures")

-- Input Settings
require("config/input")

-- Miscellanious
require("config/misc")

-- Shell Keybindings
require("config/shell-default")
-- require("config/modular-shell")

-- For Noctalia Color templates
require("noctalia").apply_theme()

-- >>> HYPRLAND VISUAL EDITOR (HVE) <<<
pcall(function()
	dofile(os.getenv("HOME") .. "/.cache/noctalia/HVE/overlay.lua")
end)
-- <<< HYPRLAND VISUAL EDITOR (HVE) <<<
