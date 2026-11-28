-- ===========================================
-- plugins.lua - Plugin management
-- ===========================================

-- Load failures must not abort the rest of the config.
local function load(name)
	local ok, err = pcall(require, name)
	if not ok then
		print(name .. ": " .. tostring(err))
	end
end

-- Plugins

-- load("plugins/hyprexpo")
-- load("plugins/scrolloverview")
-- load("plugins/dynamic-curors")
-- load("plugins/hyprbars")
-- load("plugins/hyprwinwrap")
load("plugins/mousetrap")
load("plugins/hyprcapture")
load("plugins/hyprview")
load("plugins/hyprpad")
-- load("plugins/hyprimate")
-- load("plugins/hyprdrive")
