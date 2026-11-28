-- ===========================================
-- appearance.lua
-- ===========================================

-- ===========================================
-- General
-- ===========================================
hl.config({
	general = {
		gaps_in = 4,
		gaps_out = 6,
		border_size = 0,
		layout = (function()
			local f = io.open(os.getenv("HOME") .. "/.cache/hypr/layout-state", "r")
			if f then
				local v = f:read("*a"):match("^%s*(.-)%s*$")
				f:close()
				if v == "scrolling" or v == "dwindle" then
					return v
				end
			end
			return "dwindle"
		end)(),
		resize_on_border = true,
		extend_border_grab_area = 9,
		hover_icon_on_border = true,
		allow_tearing = false,
	},
})

-- ===========================================
-- Decorations
-- ===========================================

hl.config({
	decoration = {
		rounding = 12,
		active_opacity = 1,
		inactive_opacity = 1,

		shadow = {
			enabled = true,
			range = 3,
			render_power = 3,
			color = "rgba(0,0,0,0.80)",
			offset = { 0, 0.6 },
		},

		blur = {
			enabled = true,
			size = 5,
			passes = 3,
			new_optimizations = true,
			xray = false,
			ignore_opacity = true,
			noise = 0,
			contrast = 1.0,
			brightness = 1.0,
			vibrancy = 0.1696,
			vibrancy_darkness = 0.2,
			popups = true,
			popups_ignorealpha = 0.6,
			special = false,
		},

		dim_inactive = false,
		dim_strength = 0.10,
		dim_special = 0.3,
		dim_around = 0.6,
	},
})

-- ===========================================
-- Layouts
-- ===========================================
hl.config({
	dwindle = {
		preserve_split = true,
		smart_split = false, -- Disabled for performance
		smart_resizing = false,
		permanent_direction_override = false,
		split_width_multiplier = 1.2,
		use_active_for_splits = true,
		force_split = 2,
		default_split_ratio = 1.0,
	},
})

hl.config({
	master = {
		new_status = "master",
		new_on_top = true,
		orientation = "left",
		smart_resizing = false,
		drop_at_cursor = false,
		mfact = 0.5,
	},
})

hl.config({
	scrolling = {
		fullscreen_on_one_column = true,
		column_width = 1.0,
		direction = "right",
	},
})
