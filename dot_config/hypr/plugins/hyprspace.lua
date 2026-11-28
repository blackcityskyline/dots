-- ===========================================
-- Hyprspace — workspace overview plugin
-- ===========================================

local dch = require("dch")
local c = dch.colors

local function with_alpha(color_str, alpha_hex)
	local hex = string.match(color_str, "%x%x%x%x%x%x")
	if hex then
		return "rgba(" .. hex .. alpha_hex .. ")"
	end
	return color_str
end

pcall(function()
	hl.plugin.load("/home/black/dev/clone/Hyprspace/Hyprspace.so")
end)

hl.config({
	plugin = {
		overview = {
			-- Colors
			panelColor = c.surface,
			panelBorderColor = c.primary,
			workspaceActiveBackground = with_alpha(c.primary, "cc"),
			workspaceInactiveBackground = "0x300e131c",
			workspaceActiveBorder = c.primary,
			workspaceInactiveBorder = c.secondary,
			dragAlpha = 0.5,
			disableBlur = false,

			-- Layout
			panelHeight = 160,
			panelBorderWidth = 2,
			onBottom = false,
			workspaceMargin = 12,
			reservedArea = 0,
			workspaceBorderSize = 2,
			centerAligned = false,
			hideBackgroundLayers = false,
			hideTopLayers = false,
			hideOverlayLayers = false,
			hideRealLayers = false,
			drawActiveWorkspace = false,
			overrideGaps = true,
			gapsIn = 30,
			gapsOut = 40,
			affectStrut = true,

			-- Behaviors
			autoDrag = true,
			autoScroll = true,
			exitOnClick = true,
			switchOnDrop = true,
			exitOnSwitch = true,
			showNewWorkspace = true,
			showEmptyWorkspace = false,
			showSpecialWorkspace = false,
			disableGestures = false,
			reverseSwipe = false,
			exitKey = "escape",
			overrideAnimSpeed = 1.0,
		},
	},
})

-- Keybindings
hl.bind("SUPER + TAB", function()
	hl.plugin.overview.toggle()
end, { description = "Toggle Hyprspace overview" })

hl.bind("SUPER + SHIFT + TAB", function()
	hl.plugin.overview.toggle("all")
end, { description = "Toggle Hyprspace overview on all monitors" })
