-- =====================
-- Hyprexpo
-- =====================

hl.config({
	plugin = {
		hyprexpo = {
			columns = 4,
			gaps_in = 5,
			gaps_out = 0,
			tile_rounding = 1,
			bg_col = "rgb(111111)",
			workspace_method = "first 1",
			gesture_distance = 200,
			cancel_key = "escape",
			show_cursor = 1,
			label_position = "center",
			label_show = "always",
			label_font_size = 12,
			keynav_reading_order = 1,
			selection_label_enable = 0,
			max_workspace = 16,
		},
	},
})

hl.bind("SUPER + semicolon", function()
	hl.plugin.hyprexpo.expo("toggle")
end)

hl.plugin.hyprexpo.gesture({
	fingers = 2,
	-- mods = "SUPER",
	direction = "pinch",
	action = "expo",
})

--
-- Submap Bindings
--

hl.define_submap("hyprexpo", function()
	-- Vim navigation

	hl.bind("h", function()
		hl.plugin.hyprexpo.kb_focus("left")
	end)
	hl.bind("l", function()
		hl.plugin.hyprexpo.kb_focus("right")
	end)
	hl.bind("k", function()
		hl.plugin.hyprexpo.kb_focus("up")
	end)
	hl.bind("j", function()
		hl.plugin.hyprexpo.kb_focus("down")
	end)

	-- Arrow navigation

	hl.bind("left", function()
		hl.plugin.hyprexpo.kb_focus("left")
	end)
	hl.bind("right", function()
		hl.plugin.hyprexpo.kb_focus("right")
	end)
	hl.bind("up", function()
		hl.plugin.hyprexpo.kb_focus("up")
	end)
	hl.bind("down", function()
		hl.plugin.hyprexpo.kb_focus("down")
	end)

	-- TAB Navigation

	hl.bind("tab", function()
		hl.plugin.hyprexpo.kb_focus("right")
	end)
	hl.bind("SHIFT + tab", function()
		hl.plugin.hyprexpo.kb_focus("left")
	end)

	-- Actions

	hl.bind("return", function()
		hl.plugin.hyprexpo.kb_confirm()
	end)
	hl.bind("escape", function()
		hl.plugin.hyprexpo.expo("cancel")
	end)
	hl.bind("SUPER + m", function()
		hl.plugin.hyprexpo.expo("cancel")
	end)

	-- Number keys navigation

	hl.bind("1", function()
		hl.plugin.hyprexpo.kb_selecti("1")
	end)
	hl.bind("2", function()
		hl.plugin.hyprexpo.kb_selecti("2")
	end)
	hl.bind("3", function()
		hl.plugin.hyprexpo.kb_selecti("3")
	end)
	hl.bind("4", function()
		hl.plugin.hyprexpo.kb_selecti("4")
	end)
	hl.bind("5", function()
		hl.plugin.hyprexpo.kb_selecti("5")
	end)
	hl.bind("6", function()
		hl.plugin.hyprexpo.kb_selecti("6")
	end)
	hl.bind("7", function()
		hl.plugin.hyprexpo.kb_selecti("7")
	end)
	hl.bind("8", function()
		hl.plugin.hyprexpo.kb_selecti("8")
	end)
	hl.bind("9", function()
		hl.plugin.hyprexpo.kb_selecti("9")
	end)
	hl.bind("0", function()
		hl.plugin.hyprexpo.kb_selecti("10")
	end)
end)
