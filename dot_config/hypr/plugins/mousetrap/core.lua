local M = {}

local state = {
	timer_idle = nil,
	timer_active = nil,
	mode = "idle", -- "idle" | "active"
	monitor = nil,
	zone = "none",
	time = 0,
	triggered = false,
	last_x = nil,
	last_y = nil,
	active_binding = nil,
	modifiers = {
		super = false,
		shift = false,
		ctrl = false,
		alt = false,
	},
	-- per-monitor geometry cache, invalidated when monitor identity/scale/
	-- transform changes, so we don't redo the scale/transform arithmetic
	-- and the config.geometry table lookup on every single tick.
	cache = {
		monitor_name = nil,
		scale = nil,
		transform = nil,
		width = nil,
		height = nil,
		geometry = nil,
	},
}

local get_cursor = hl.get_cursor_pos
local get_monitor = hl.get_monitor_at_cursor
local create_timer = hl.timer

local EMPTY_GEOM = {}
local config = nil

-- active_interval mirrors config.poll.active_ms; used for state.time
-- accounting instead of a hardcoded constant so delay-based binds stay
-- correct regardless of configured poll rate.
local active_interval = 16
local idle_interval = 50
local adaptive = true

local function refresh_cache(monitor)
	local c = state.cache
	if c.monitor_name == monitor.name and c.scale == monitor.scale and c.transform == monitor.transform then
		return c
	end

	local scale = monitor.scale or 1
	local inv_scale = 1 / scale
	local width, height = monitor.width * inv_scale, monitor.height * inv_scale

	local transform = monitor.transform or 0
	if transform == 1 or transform == 3 then
		width, height = height, width
	end

	c.monitor_name = monitor.name
	c.scale = scale
	c.transform = transform
	c.width = width
	c.height = height
	c.geometry = config.geometry[monitor.name] or config.geometry.default or EMPTY_GEOM

	return c
end

local function get_zone_at_pos(x, y, geom, width, height)
	local corner = geom.corner or 4
	local edge = geom.edge or 2

	if y < corner then
		if x < corner then
			return "top-left"
		end
		if x > (width - corner) then
			return "top-right"
		end
		if y < edge then
			return "top"
		end
	elseif y > (height - corner) then
		if x < corner then
			return "bottom-left"
		end
		if x > (width - corner) then
			return "bottom-right"
		end
		if y > (height - edge) then
			return "bottom"
		end
	elseif x < edge then
		return "left"
	elseif x > (width - edge) then
		return "right"
	end

	return "none"
end

local function get_active_binding(zone)
	local binds = config.binds[zone]
	if not binds then
		return nil
	end

	local sm = state.modifiers
	for _, b in ipairs(binds) do
		local bm = b.modifiers
		if bm.super == sm.super and bm.shift == sm.shift and bm.ctrl == sm.ctrl and bm.alt == sm.alt then
			return b
		end
	end
	return nil
end

local function switch_to_idle()
	if state.mode == "idle" then
		return
	end
	state.mode = "idle"
	if state.timer_active then
		state.timer_active:set_enabled(false)
	end
	if state.timer_idle then
		state.timer_idle:set_enabled(true)
	end
end

local function switch_to_active()
	if state.mode == "active" then
		return
	end
	state.mode = "active"
	if state.timer_idle then
		state.timer_idle:set_enabled(false)
	end
	if state.timer_active then
		state.timer_active:set_enabled(true)
	end
end

-- Full logic: delay accounting, flick detection, callback firing.
-- Runs at active_interval while the cursor is anywhere near an edge.
local function tick_active()
	if not config then
		return
	end

	local cursor = get_cursor()
	local monitor = get_monitor()
	if not monitor then
		return
	end

	local c = refresh_cache(monitor)
	local x, y = cursor.x - monitor.x, cursor.y - monitor.y
	local zone = get_zone_at_pos(x, y, c.geometry, c.width, c.height)

	local binding = get_active_binding(zone)

	local last_x = state.last_x
	local last_y = state.last_y
	state.last_x, state.last_y = x, y

	if zone ~= state.zone or monitor.name ~= state.monitor or binding ~= state.active_binding then
		state.zone, state.monitor, state.active_binding = zone, monitor.name, binding
		state.time, state.triggered = 0, false

		if zone ~= "none" and binding then
			if binding.flick_sq then
				if last_x and last_y then
					local dx = x - last_x
					local dy = y - last_y

					if (dx * dx + dy * dy) >= binding.flick_sq then
						state.triggered = true
						binding.callback(zone, monitor.name)
					else
						state.triggered = true
					end
				else
					state.triggered = true
				end
			end
		end
	elseif zone ~= "none" and binding and not state.triggered then
		state.time = state.time + active_interval

		if not binding.flick_sq and state.time >= binding.delay then
			state.triggered = true
			binding.callback(zone, monitor.name)
		end
	end

	if adaptive and zone == "none" then
		switch_to_idle()
	end
end

-- Cheap check: just figure out the zone and, if it's no longer "none",
-- hand off to the active timer. Avoids binding lookups / delay-state
-- bookkeeping while the cursor is nowhere near an edge, which is the
-- overwhelming majority of the time in normal use.
local function tick_idle()
	if not config then
		return
	end

	local cursor = get_cursor()
	local monitor = get_monitor()
	if not monitor then
		return
	end

	local c = refresh_cache(monitor)
	local x, y = cursor.x - monitor.x, cursor.y - monitor.y
	local zone = get_zone_at_pos(x, y, c.geometry, c.width, c.height)

	state.last_x, state.last_y = x, y

	if zone ~= "none" then
		switch_to_active()
	end
end

function M.init(active_config)
	config = active_config
	local poll = config.poll or {}
	active_interval = poll.active_ms or 16
	idle_interval = poll.idle_ms or 50
	adaptive = poll.adaptive
	if adaptive == nil then
		adaptive = true
	end
end

function M.set_modifiers(modifiers)
	if type(modifiers) ~= "table" then
		return
	end
	for k, v in pairs(modifiers) do
		if state.modifiers[k] ~= nil then
			state.modifiers[k] = v
		end
	end
end

function M.start()
	state.last_x, state.last_y = nil, nil
	state.zone, state.monitor, state.time, state.triggered = "none", nil, 0, false
	state.active_binding = nil

	if adaptive then
		if not state.timer_idle then
			state.timer_idle = create_timer(tick_idle, { type = "repeat", timeout = idle_interval })
		end
		if not state.timer_active then
			state.timer_active = create_timer(tick_active, { type = "repeat", timeout = active_interval })
			state.timer_active:set_enabled(false)
		end
		state.mode = "idle"
		state.timer_idle:set_enabled(true)
	else
		-- non-adaptive: behave like the old single always-on fast timer
		if not state.timer_active then
			state.timer_active = create_timer(tick_active, { type = "repeat", timeout = active_interval })
		end
		state.mode = "active"
		state.timer_active:set_enabled(true)
	end
end

function M.stop()
	if state.timer_idle then
		state.timer_idle:set_enabled(false)
	end
	if state.timer_active then
		state.timer_active:set_enabled(false)
	end
	state.zone, state.monitor, state.time, state.triggered = "none", nil, 0, false
	state.last_x, state.last_y = nil, nil
	state.active_binding = nil
end

function M.toggle()
	local running = (state.timer_idle and state.timer_idle:is_enabled())
		or (state.timer_active and state.timer_active:is_enabled())

	if not running then
		M.start()
	else
		M.stop()
	end
end

function M.status()
	if state.timer_idle and state.timer_idle:is_enabled() then
		return true
	end
	if state.timer_active and state.timer_active:is_enabled() then
		return true
	end
	return false
end

return M
