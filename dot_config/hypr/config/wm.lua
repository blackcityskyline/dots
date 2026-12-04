-- ===========================================
-- wm.lua — the pyprland plugins this setup used, rewritten natively
-- ===========================================
-- Covers: scratchpads, layout_center, stash, workspaces_follow_focus,
-- toggle_special, magnify. `expose` is hyprview now, lost floating windows are
-- misc.new_float_force_onscreen, and pypr's daemon is gone.
--
-- State lives in this Lua state, so `hyprctl reload` starts it empty — same as
-- restarting pyprland. hyprpad/hyprbars reach it through `hyprctl eval`, which
-- shares the state: see _G.hyprwm at the bottom.

local S = "SUPER"
local SC = "SUPER + CTRL"
local SS = "SUPER + SHIFT"

local function windows()
	return hl.get_windows()
end

local function by_address(addr)
	if not addr then
		return nil
	end
	for _, w in ipairs(windows()) do
		if w.address == addr then
			return w
		end
	end
	return nil
end

local function by_class(class)
	for _, w in ipairs(windows()) do
		if w.class == class then
			return w
		end
	end
	return nil
end

-- Monitor size in layout px; width/height are device px.
local function mon_size(mon)
	local scale = mon.scale or 1
	return mon.width / scale, mon.height / scale
end

local function set_float(w, on)
	hl.dispatch(hl.dsp.window.float({ window = w, action = on and "enable" or "disable" }))
end

local function set_pin(w, on)
	hl.dispatch(hl.dsp.window.pin({ window = w, action = on and "enable" or "disable" }))
end

-- `follow = false` is the movetoworkspacesilent variant.
local function move_to(w, ws)
	hl.dispatch(hl.dsp.window.move({ window = w, workspace = ws, follow = false }))
end

local function focus(w)
	hl.dispatch(hl.dsp.focus({ window = w }))
end

local function toggle_special(name)
	hl.dispatch(hl.dsp.workspace.toggle_special(name))
end

-------------------------------------------------------------------- scratchpads
-- pypr placed each pad by its animation direction, not always centered: fromTop
-- sits at the top edge, fromRight hugs the right edge, and so on, `margin` px
-- from the screen edge. The direction also picks the off-screen spot the window
-- slides in from. Same table, same behaviour.
local scratchpads = {
	term = { cmd = "foot --class scratch-term", class = "scratch-term", size = { 0.7, 0.5 }, animation = "fromTop", margin = 50 },
	volume = { cmd = "pavucontrol", class = "org.pulseaudio.pavucontrol", size = { 0.35, 0.8 }, animation = "fromRight", hide_on_unfocus = true },
	files = { cmd = "strata", class = "io.github.lgse.Strata", size = { 0.6, 0.7 }, animation = "fromBottom", margin = 50, hide_on_unfocus = true },
	btop = { cmd = "foot --class scratch-btop -e btop", class = "scratch-btop", size = { 0.5, 0.7 }, animation = "fromLeft", margin = 50, hide_on_unfocus = true },
}

-- pypr's default margin.
local DEFAULT_MARGIN = 60

for name, sp in pairs(scratchpads) do
	sp.space = "scratch-" .. name
	hl.window_rule({
		name = "scratchpad-" .. name,
		match = { class = "^" .. sp.class .. "$" },
		float = true,
		workspace = "special:" .. sp.space .. " silent",
		-- Initial hint only: clients like foot reset the size after mapping, so
		-- scratch_geometry() wins on every show.
		size = string.format("%d%% %d%%", math.floor(sp.size[1] * 100), math.floor(sp.size[2] * 100)),
		center = true,
	})
end

-- Final on-screen spot: edge-aligned along the animation axis, centered otherwise.
local function scratch_geometry(sp, mon)
	local mw, mh = mon_size(mon)
	local width, height = math.floor(mw * sp.size[1]), math.floor(mh * sp.size[2])
	local margin = sp.margin or DEFAULT_MARGIN
	local x = mon.x + math.floor((mw - width) / 2)
	local y = mon.y + math.floor((mh - height) / 2)
	if sp.animation == "fromTop" then
		y = mon.y + margin
	elseif sp.animation == "fromBottom" then
		y = mon.y + mh - height - margin
	elseif sp.animation == "fromLeft" then
		x = mon.x + margin
	elseif sp.animation == "fromRight" then
		x = mon.x + mw - width - margin
	end
	return width, height, x, y
end

-- Off-screen spot for the slide. A whole monitor past the edge, so the window
-- never shows up on a neighbouring monitor.
local function scratch_offset(sp, width, height, x, y, mon)
	local mw, mh = mon_size(mon)
	if sp.animation == "fromTop" then
		return x, mon.y - height - mh
	elseif sp.animation == "fromBottom" then
		return x, mon.y + 2 * mh
	elseif sp.animation == "fromRight" then
		return mon.x + 2 * mw, y
	elseif sp.animation == "fromLeft" then
		return mon.x - width - mw, y
	end
	return x, y
end

local function place(w, x, y)
	hl.dispatch(hl.dsp.window.move({ window = w, x = x, y = y }))
end

local function scratch_show(sp)
	local mon = hl.get_active_monitor()
	if not mon then
		return
	end

	local w = by_class(sp.class)
	if not w then
		hl.exec_cmd(sp.cmd)
		return
	end

	local width, height, x, y = scratch_geometry(sp, mon)
	hl.dispatch(hl.dsp.window.resize({ window = w, x = width, y = height }))
	local ox, oy = scratch_offset(sp, width, height, x, y, mon)
	place(w, ox, oy)

	-- Two frames, not one batch: Hyprland coalesces the off-screen preposition
	-- and the reveal into a single frame and the slide never plays. pypr slept
	-- ONE_FRAME between them for the same reason.
	hl.timer(function()
		local cur = by_class(sp.class)
		if not cur then
			return
		end
		move_to(cur, hl.get_active_workspace())
		hl.timer(function()
			local now = by_class(sp.class)
			if not now then
				return
			end
			place(now, x, y)
			-- Focus warps the pointer into the window, so it has to come after
			-- the window is on-screen: focusing the prepositioned one dragged
			-- the cursor onto the screen edge and popped the shell bar.
			focus(now)
			hl.dispatch(hl.dsp.window.bring_to_top())
		end, { timeout = 20, type = "oneshot" })
	end, { timeout = 20, type = "oneshot" })
end

local function scratch_hide(sp)
	local w = by_class(sp.class)
	if not w then
		return
	end
	local mon = w.monitor or hl.get_active_monitor()
	if not mon then
		move_to(w, "special:" .. sp.space)
		return
	end

	local width, height, x, y = scratch_geometry(sp, mon)
	local ox, oy = scratch_offset(sp, width, height, x, y, mon)
	place(w, ox, oy)
	-- Let the slide finish before parking it.
	hl.timer(function()
		local cur = by_class(sp.class)
		if cur then
			move_to(cur, "special:" .. sp.space)
			place(cur, x, y)
		end
	end, { timeout = 180, type = "oneshot" })
end

local function scratch_visible(sp)
	local w = by_class(sp.class)
	local active = hl.get_active_workspace()
	return w ~= nil
		and w.workspace ~= nil
		and not w.workspace.special
		and active ~= nil
		and w.workspace.id == active.id
end

local function scratch_toggle(name)
	local sp = scratchpads[name]
	if not sp then
		return
	end
	if scratch_visible(sp) then
		scratch_hide(sp)
	else
		scratch_show(sp)
	end
end

-- unfocus=hide for the pads that asked for it.
hl.on("window.active", function(w)
	for _, sp in pairs(scratchpads) do
		if sp.hide_on_unfocus and scratch_visible(sp) and (w == nil or w.class ~= sp.class) then
			scratch_hide(sp)
		end
	end
end)

------------------------------------------------------------------ layout center
-- The focused window is floated, centered and sized to the monitor minus
-- margin; the rest stay tiled behind it. `centered[id]` marks the workspace.
local MARGIN = 80
local centered = {}

local function centered_window(ws)
	local mark = ws and centered[ws.id]
	return mark and by_address(mark.addr)
end

local function centered_prepare(w)
	local mon = w.monitor or hl.get_active_monitor()
	if not mon then
		return
	end
	local width, height = mon_size(mon)
	if not w.floating then
		set_float(w, true)
	end
	hl.dispatch(hl.dsp.window.resize({ window = w, x = width - 2 * MARGIN, y = height - 2 * MARGIN }))
	hl.dispatch(hl.dsp.window.move({ window = w, x = mon.x + MARGIN, y = mon.y + MARGIN }))
end

-- Same window order pypr used: tiled windows plus the centered one.
local function centered_order(ws)
	local main = centered_window(ws)
	local list = {}
	for _, w in ipairs(hl.get_windows({ workspace = ws })) do
		if not w.floating or (main and w.address == main.address) then
			list[#list + 1] = w
		end
	end
	table.sort(list, function(a, b)
		return a.address < b.address
	end)
	return list
end

local function centered_toggle()
	local ws = hl.get_active_workspace()
	if not ws then
		return
	end

	local main = centered_window(ws)
	if main then
		set_float(main, false)
		centered[ws.id] = nil
		return
	end

	local w = hl.get_active_window()
	if not w or not w.workspace or w.workspace.id ~= ws.id then
		return
	end
	centered_prepare(w)
	centered[ws.id] = { addr = w.address }
end

local function centered_step(dir)
	local ws = hl.get_active_workspace()
	local main = centered_window(ws)
	if not main then
		hl.dispatch(hl.dsp.focus({ direction = dir > 0 and "right" or "left" }))
		return
	end

	local list = centered_order(ws)
	if #list < 2 then
		return
	end

	local index = 1
	for i, w in ipairs(list) do
		if w.address == main.address then
			index = i
		end
	end

	local target = list[(index - 1 + dir) % #list + 1]
	if target.address == main.address then
		return
	end

	set_float(main, false)
	centered_prepare(target)
	focus(target)
	centered[ws.id] = { addr = target.address }
end

-- hyprpad's 3-finger double-tap: enter on normal windows, then cycle.
local function centered_tap()
	local ws = hl.get_active_workspace()
	if centered_window(ws) then
		centered_step(-1)
	else
		centered_toggle()
	end
end

-- pypr's on_new_client=focus: a new tiled window becomes the centered one.
hl.on("window.open", function(w)
	for _, sp in pairs(scratchpads) do
		if w.class == sp.class then
			scratch_show(sp)
		end
	end

	local ws = w.workspace
	local main = centered_window(ws)
	if not main or main.address == w.address or w.floating then
		return
	end
	set_float(main, false)
	centered_prepare(w)
	centered[ws.id] = { addr = w.address }
end)

-------------------------------------------------------------------- stash
-- Named single-window overlays: parked on special:st-<name>, shown floating,
-- pinned and placed at the configured spot.
local stashes = {
	S = { size = { 0.24, 0.54 }, position = { 0.76, 0.22 }, preserve_aspect = true },
	C = { size = { 0.24, 0.54 }, position = { 0.76, 0.22 }, preserve_aspect = true },
}
local stash_slots = {}

local function stash_space(name)
	return "special:st-" .. name
end

local function stash_window(slot)
	return slot and by_address(slot.addr)
end

local function stash_capture(name, w)
	local def = stashes[name]
	local slot = stash_slots[name]
	if not slot or not def.preserve_aspect then
		return
	end
	local mon = w.monitor or hl.get_active_monitor()
	slot.size = { w = w.size.x, h = w.size.y }
	slot.pos = { x = w.at.x - (mon and mon.x or 0), y = w.at.y - (mon and mon.y or 0) }
end

local function stash_apply(name, w)
	local def = stashes[name]
	local slot = stash_slots[name]
	local mon = w.monitor or hl.get_active_monitor()
	if not mon then
		return
	end

	local width, height, x, y
	if def.preserve_aspect and slot and slot.size and slot.pos then
		width, height = slot.size.w, slot.size.h
		x, y = slot.pos.x, slot.pos.y
	else
		local mw, mh = mon_size(mon)
		width, height = math.floor(mw * def.size[1]), math.floor(mh * def.size[2])
		x, y = math.floor(mw * def.position[1]), math.floor(mh * def.position[2])
	end

	hl.dispatch(hl.dsp.window.resize({ window = w, x = width, y = height }))
	hl.dispatch(hl.dsp.window.move({ window = w, x = mon.x + x, y = mon.y + y }))
end

local function stash_send(name)
	if not stashes[name] then
		return
	end

	local w = hl.get_active_window()
	if not w or not w.workspace then
		return
	end

	local slot = stash_slots[name]
	if slot and slot.addr == w.address then
		-- Sent again: release it back to the active workspace, tile again.
		if slot.visible then
			set_pin(w, false)
		end
		move_to(w, hl.get_active_workspace())
		if not slot.was_floating then
			set_float(w, false)
		end
		focus(w)
		stash_slots[name] = nil
		return
	end

	if slot then
		local old = stash_window(slot)
		if old then
			if slot.visible then
				set_pin(old, false)
			end
			move_to(old, hl.get_active_workspace())
			if not slot.was_floating then
				set_float(old, false)
			end
		end
		stash_slots[name] = nil
	end

	stash_slots[name] = { addr = w.address, was_floating = w.floating, visible = false }
	move_to(w, stash_space(name))
	if not w.floating then
		set_float(w, true)
	end
end

local function stash_toggle(name)
	local slot = stash_slots[name]
	if not slot then
		return
	end
	local w = stash_window(slot)
	if not w then
		stash_slots[name] = nil
		return
	end

	if slot.visible then
		stash_capture(name, w)
		set_pin(w, false)
		move_to(w, stash_space(name))
		slot.visible = false
	else
		move_to(w, hl.get_active_workspace())
		stash_apply(name, w)
		set_pin(w, true)
		focus(w)
		slot.visible = true
	end
end

-- Drop state for closed windows.
hl.on("window.close", function(w)
	local ws = w.workspace
	if ws and centered[ws.id] and centered[ws.id].addr == w.address then
		centered[ws.id] = nil
	end
	for name, slot in pairs(stash_slots) do
		if slot.addr == w.address then
			stash_slots[name] = nil
		end
	end
end)

--------------------------------------------------------- workspaces follow focus
-- Free workspaces 1..10 move to the focused monitor, skipping workspaces that
-- are active on another one. Debounced like pypr's 100ms sleep.
local MAX_WORKSPACES = 10
local follow_gen = 0
hl.on("monitor.focused", function(mon)
	follow_gen = follow_gen + 1
	local gen = follow_gen
	hl.timer(function()
		if gen ~= follow_gen then
			return
		end
		local focused = hl.get_active_monitor()
		if not focused or focused.id ~= mon.id then
			return
		end

		local busy = {}
		for _, other in ipairs(hl.get_monitors()) do
			local ws = other.active_workspace
			if other.id ~= focused.id and ws then
				busy[ws.id] = true
			end
		end

		local own = focused.active_workspace and focused.active_workspace.id
		for n = 1, MAX_WORKSPACES do
			if n ~= own and not busy[n] then
				hl.dispatch(hl.dsp.workspace.move({ monitor = focused, workspace = n }))
			end
		end
	end, { timeout = 100, type = "oneshot" })
end)

-- pypr's lost_windows: native option keeps new floats on screen.
hl.config({ misc = { new_float_force_onscreen = 1 } })

-------------------------------------------------------------------------------- binds
hl.bind(SC .. " + Return", function()
	scratch_toggle("term")
end, { description = "Toggle scratchpad terminal" })
hl.bind(SS .. " + Return", function()
	scratch_toggle("volume")
end, { description = "Toggle scratchpad volume" })
hl.bind(SS .. " + E", function()
	scratch_toggle("files")
end, { description = "Toggle scratchpad files" })
hl.bind(SS .. " + C", function()
	scratch_toggle("btop")
end, { description = "Toggle scratchpad btop" })

-- Enter layout center, then cycle backwards — same as the 3-finger double-tap.
hl.bind(S .. " + Escape", centered_tap, { description = "Layout center (enter / cycle)" })
hl.bind(S .. " + F2", function()
	centered_step(1)
end, { description = "Layout center next" })

hl.bind(S .. " + N", function()
	local w = hl.get_active_window()
	if not w then
		return
	end
	if w.workspace and w.workspace.special then
		move_to(w, hl.get_active_workspace())
		toggle_special("stash")
		focus(w)
	else
		move_to(w, "special:stash")
	end
end, { description = "Move window to stash" })
hl.bind(SC .. " + N", hl.dsp.workspace.toggle_special("stash"), { description = "Toggle stash workspace" })

hl.bind(SS .. " + S", function()
	stash_toggle("S")
end, { description = "Toggle stash S" })
hl.bind(SC .. " + S", function()
	stash_send("S")
end, { description = "Send to stash S" })

-- magnify: pypr only animated cursor:zoom_factor.
local function zoom(delta, reset)
	local factor = hl.get_config("cursor:zoom_factor")
	if type(factor) ~= "number" then
		factor = 1
	end
	local value = reset and 1 or math.max(1, factor + delta)
	hl.exec_cmd(string.format("hyprctl keyword cursor:zoom_factor %.2f", value))
end

hl.bind(S .. " + Z", function()
	zoom(0.5, false)
end, { description = "Zoom in" })
hl.bind(SS .. " + Z", function()
	zoom(0, true)
end, { description = "Reset zoom" })

-- expose: hyprview owns that now.
hl.bind(SS .. " + A", function()
	if hl.plugin.hyprview and hl.plugin.hyprview.all then
		hl.plugin.hyprview.all()
	end
end, { description = "Expose all windows" })

----------------------------------------------------------------------------- exports
-- hyprpad (gestures are exec-only) and hyprbars reach these via `hyprctl eval`.
_G.hyprwm = {
	centered_toggle = centered_toggle,
	centered_prev = function()
		centered_step(-1)
	end,
	centered_next = function()
		centered_step(1)
	end,
	centered_tap = centered_tap,
	scratch_toggle = scratch_toggle,
	stash_toggle = stash_toggle,
	stash_send = stash_send,
}
