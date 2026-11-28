local mousetrap = require("../plugins/mousetrap.init").setup({
	geometry = {
		default = { corner = 4, edge = 2 },
		["eDP-1"] = { corner = 60, edge = 10 },
	},
})

-- -- Cursor touches the edge
-- mousetrap.bind("top-left", function()
-- 	hl.exec_cmd("notify-send 'Mousetrap: Touching'")
-- end)

-- =============
-- Edges
-- =============

mousetrap.bind("top", function()
	-- hl.exec_cmd("notify-send 'Mousetrap: Delayed touch'")
	hl.exec_cmd("~/bin/noctalia/autohide-bar toggle topbar")
end, { delay = 500 })

mousetrap.bind("left", function()
	-- 	-- hl.exec_cmd("notify-send 'Mousetrap: Delayed touch'")
	hl.exec_cmd("noctalia msg desktop-widgets-toggle")
end, { delay = 1999 })

mousetrap.bind("right", function()
	-- hl.exec_cmd("notify-send 'Mousetrap: Delayed touch'")
	hl.exec_cmd("~/bin/noctalia/noctalia-bulk")
end, { delay = 999 })

-- =============
-- Corners
-- =============

-- Top
mousetrap.bind("top-right", function()
	-- hl.exec_cmd("notify-send 'Mousetrap: Workspace overview'")
	-- hl.plugin.hymission.toggle("onlycurrentworkspace")
	hl.plugin.hyprview.one()
end, { delay = 200 })

mousetrap.bind("top-left", function()
	hl.exec_cmd("noctalia msg screenshot-fullscreen")
end, { delay = 400 })

-- Bottom
mousetrap.bind("bottom-right", function()
	-- hl.exec_cmd("notify-send 'Mousetrap: Workspace overview'")
	hl.plugin.hyprview.all()
end, { delay = 200 })

mousetrap.bind("bottom-left", function()
	hl.exec_cmd("~/bin/others/hexecute-wrapper")
end, { delay = 200 })

-- Initialize
mousetrap.start()
