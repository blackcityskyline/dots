-- ==================================================
-- gestures.lua - Mouse Bindings & Touchpad Gestures
-- ==================================================

local altMod = "ALT"
local mainMod = "SUPER"

-- RMB & LMB actions
hl.bind(altMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(altMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Change floating or tiling state
hl.gesture({
	fingers = 3,
	direction = "up",
	action = function()
		hl.dispatch(hl.dsp.exec_cmd("~/bin/hypr/float-toggle"))
	end,
})

-- Fullscreen toggle by swipe
hl.gesture({
	fingers = 4,
	direction = "up",
	scale = 1.5,
	action = "fullscreen",
})

-- Change workspace by swipe
hl.gesture({
	fingers = 3,
	direction = "horizontal",
	scale = 1.7,
	action = "workspace",
})

-- Close window by swipe
hl.gesture({
	fingers = 3,
	direction = "down",
	scale = 0.8,
	action = "close",
})

-- Pinch zoom
hl.gesture({
	fingers = 2,
	direction = "pinch",
	mods = "ALT",
	action = "cursorZoom",
	zoom_level = 1,
	mode = "live", -- or instant
})

-- Swipe scrolling layout
hl.gesture({
	fingers = 4,
	direction = "right",
	scale = 1.5,
	action = function()
		hl.dispatch(hl.dsp.layout("move -col"))
	end,
})

hl.gesture({
	fingers = 4,
	direction = "left",
	scale = 1.5,
	action = function()
		hl.dispatch(hl.dsp.layout("move +col"))
	end,
})
