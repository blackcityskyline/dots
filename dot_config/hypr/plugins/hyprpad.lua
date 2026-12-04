-- hyprpad: touchpad edge gestures as a native Hyprland plugin.
--
-- Full reference config. The bindings that are active are the ones in use; the
-- commented ones are available but unset, so uncommenting one is all it takes.

-- hyprctl-plugin-load only registers the path: Hyprland dlopens it after the
-- config pass, so the API is nil until the reload that follows. Do not treat
-- that as an error.
pcall(function()
	hl.plugin.load("/home/black/dev/me/hyprpad/build/hyprpad.so")
end)

if hl.plugin.hyprpad == nil then
	return
end

-- Small builders keep the bindings Lua instead of a wall of table literals.
local function notify(text)
	return { "notify-send", "hyprpad", text }
end

local function shell(command)
	return { "sh", "-c", command }
end

local gestures = {}
local function gesture(zone, direction, action, fingers)
	gestures[#gestures + 1] = {
		zone = zone,
		direction = direction,
		action = action,
		fingers = fingers, -- nil accepts any count; 1..4 selects one
	}
end

------------------------------------------------------------------- whole pad
-- Anywhere on the pad, never held back; the action runs in addition.
-- gesture("pad", "tap", notify("pad tap"), 3)
-- gesture("pad", "tap", { "notify-send", "edgepad test", "3 fingers tap (anywhere)" }, 3)

-- 3-finger double-tap: first tap enters layout center, later taps cycle windows.
-- State lives in config/wm.lua; hyprctl eval shares its Lua state.
gesture("pad", "double-tap", { "hyprctl", "eval", "hyprwm.centered_tap()" }, 3)
-- gesture("pad", "double-tap", { log = true }, 4)

-------------------------------------------------------------------- top edge
gesture("top", "left", { "vicinae", "vicinae://launch/@black/brotab/tabs-list" })
-- gesture("top", "right", notify("top right"))
gesture("top", "right", { "hyprctl", "eval", "hl.plugin.hyprview.all()" })
-- gesture("top", "up", notify("top up"))
-- gesture("top", "down", notify("top down"))
gesture("top", "tap", { "noctalia", "msg", "panel-toggle", "launcher" })
-- gesture("top", "double-tap", notify("top double tap"))

-- Finger-count variants win over the binding without `fingers`.
gesture("top", "left", { "notify-send", "edgepad test", "top: 2 fingers left" }, 2)
gesture("top", "left", { "notify-send", "edgepad test", "top: 3 fingers left" }, 3)
gesture("top", "right", { "notify-send", "edgepad test", "top: 2 fingers right" }, 2)
gesture("top", "right", { "notify-send", "edgepad test", "top: 3 fingers right" }, 3)

----------------------------------------------------------------- bottom edge
gesture("bottom", "left", { "noctalia", "msg", "plugin", "alexander/screen-toolkit:service", "all", "toggle" })
-- gesture("bottom", "right", notify("bottom right"))
gesture("bottom", "right", { "hyprctl", "eval", "hl.plugin.hyprview.one()" })
-- gesture("bottom", "up", notify("bottom up"))
-- gesture("bottom", "down", notify("bottom down"))
gesture("bottom", "tap", { "noctalia", "msg", "panel-toggle", "control-center" })
-- gesture("bottom", "double-tap", notify("bottom double tap"))

gesture("bottom", "left", { "notify-send", "edgepad test", "bottom: 2 fingers left" }, 2)
gesture("bottom", "left", { "notify-send", "edgepad test", "bottom: 3 fingers left" }, 3)
gesture("bottom", "right", { "notify-send", "edgepad test", "bottom: 2 fingers right" }, 2)
gesture("bottom", "right", { "notify-send", "edgepad test", "bottom: 3 fingers right" }, 3)

-- Left and right edges host the sliders below, so a directional swipe there is
-- rejected at setup(). Taps are still allowed.
-- gesture("left", "tap", { "noctalia", "msg", "screenshot-region" })
-- gesture("right", "tap", { "vicinae", "toggle" })
-- gesture("left", "double-tap", notify("left double tap"))
-- gesture("right", "double-tap", notify("right double tap"))

---------------------------------------------------------------------- sliders
-- Left/right edges take up/down, top/bottom take left/right. `step` is the
-- fraction of the axis between repeats; smaller means more steps.
local sliders = {
	{
		zone = "left",
		step = 0.02,
		up = { "brightnessctl", "set", "1%+" },
		down = { "brightnessctl", "set", "1%-" },
	},

	{
		zone = "right",
		step = 0.02,
		up = { "wpctl", "set-volume", "@DEFAULT_SINK@", "1%+" },
		down = { "wpctl", "set-volume", "@DEFAULT_SINK@", "1%-" },
	},

	-- Only when that edge has no swipe binding.
	-- { zone = "top", step = 0.04,
	--   left = { "playerctl", "position", "5-" },
	--   right = { "playerctl", "position", "5+" } },
	-- { zone = "bottom", step = 0.04,
	--   left = { "playerctl", "previous" },
	--   right = { "playerctl", "next" } },
}

----------------------------------------------------------------------- setup
local called, applied, setupErr = pcall(function()
	return hl.plugin.hyprpad.setup({
		-- "auto" takes the first touchpad-looking device.
		device = "auto",
		-- device = "/dev/input/event12",

		-- Default edge band, then per-edge overrides. Fractions of the pad, each
		-- between 0 and 0.5.
		edge_width = 0.04,
		left_edge_width = 0.04,
		right_edge_width = 0.02,
		top_edge_width = 0.06,
		bottom_edge_width = 0.08,

		-- Timing and distance; the values here are the defaults.
		tap_min_duration_ms = 40, -- shorter holds are not taps
		tap_max_duration_ms = 180,
		double_tap_timeout_ms = 300,
		double_tap_max_distance = 0.04,
		swipe_min_distance = 0.05,

		-- Only edge slider contacts are swallowed; swipes and taps let the
		-- pointer through.
		swallow_pointer = true,

		-- Optional low-pass for this pad's light-pressure jitter.
		smooth_pointer = true,
		smooth_strength = 0.6, -- 0 = off, 1 = maximum damping

		-- Suppress gestures and slider steps for a moment after a keystroke.
		block_while_typing = { enabled = true, timeout_ms = 500 },

		gestures = gestures,
		sliders = sliders,
	})
end)

if not called then
	print("hyprpad: " .. tostring(applied))
elseif not applied then
	print("hyprpad: " .. tostring(setupErr))
end
