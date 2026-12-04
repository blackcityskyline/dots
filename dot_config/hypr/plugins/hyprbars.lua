local c = require("dch.dch-colors-extended")

local function with_alpha(color_str, alpha_hex)
	local hex = string.match(color_str, "#?(%x%x%x%x%x%x)")
	if hex then
		local r = tonumber(string.sub(hex, 1, 2), 16)
		local g = tonumber(string.sub(hex, 3, 4), 16)
		local b = tonumber(string.sub(hex, 5, 6), 16)
		local a = tonumber(alpha_hex, 16)
		return string.format("rgba(%d, %d, %d, %.2f)", r, g, b, a / 255)
	end
	return color_str
end

local function pct(color_str, opacity)
	local hex = string.match(color_str, "#?(%x%x%x%x%x%x)")
	if hex then
		local r = tonumber(string.sub(hex, 1, 2), 16)
		local g = tonumber(string.sub(hex, 3, 4), 16)
		local b = tonumber(string.sub(hex, 5, 6), 16)
		return string.format("rgba(%d, %d, %d, %.2f)", r, g, b, opacity / 100)
	end
	return color_str
end

hl.config({
	plugin = {
		hyprbars = {
			bar_height = 22,
			bar_color = pct(c.surface_dim, 70),
			bar_blur = true,
			bar_buttons_alignment = "right",
			bar_padding = 10,
			bar_button_padding = 8,
			bar_text_size = 13,
			bar_text_weight = "medium",
			bar_part_of_window = false,
			col = {
				text = with_alpha(c.on_surface, "cc"),
			},
			on_double_click = "hyprctl eval 'hl.dispatch(hl.dsp.window.fullscreen())'",
		},
	},
})

hl.plugin.hyprbars.add_button({
	bg_color = c.primary,
	fg_color = c.primary,
	size = 13,
	icon = "×",
	action = "exec hyprctl eval 'hl.dispatch(hl.dsp.window.close())'",
})

hl.plugin.hyprbars.add_button({
	bg_color = c.on_surface,
	fg_color = c.on_surface,
	size = 13,
	icon = "−",
	action = "exec hyprctl eval 'hyprwm.centered_toggle()'",
})

hl.plugin.hyprbars.add_button({
	bg_color = c.outline,
	fg_color = c.outline,
	size = 13,
	icon = "+",
	action = "exec hyprctl eval 'hyprwm.centered_next()'",
})

function apply_no_bar_to_classes(classes)
	local pattern = "^( " .. table.concat(classes, "|") .. " )$"
	hl.window_rule({
		match = { class = pattern },
		["hyprbars:no_bar"] = true,
	})
end

local my_classes = {
	-- "org.gnome.Nautilus",
	-- "pcmanfm",
	"md.obsidian.Obsidian",
	"zen",
	-- "brave",
	-- "firefox",
	-- "helium",
	-- "app.hiddify.com",
	-- "karing",
}
apply_no_bar_to_classes(my_classes)

hl.window_rule({
	name = "BAR INACTIVE",
	match = {
		focus = false,
	},
	["hyprbars:bar_color"] = pct(c.surface_dim, 70),
	["hyprbars:title_color"] = with_alpha(c.on_surface, "66"),
})
