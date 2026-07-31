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
require("animations/noanim")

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

-- Gestures
require("config/gestures")

-- Input Settings
require("config/input")

-- Miscellanious
require("config/misc")

-- Shell Keybindings
require("config/noctalia-shell")
-- require("config/modular-shell")

-- For Noctalia Color templates
require("noctalia").apply_theme()