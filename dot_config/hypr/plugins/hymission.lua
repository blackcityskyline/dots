hl.plugin.load("/home/black/dev/clone/hymission-fix/build-cmake/libhymission.so")
hl.config({
	plugin = {
		hymission = {
			outer_padding_top = 85,
			debug_logs = 0,
			layout_engine = "natural",
			layout_engine_forceall = "grid",
			niri_mode = 0,
			switch_release_key = "Super_L",
			workspace_strip_anchor = "top",
			overview_focus_follows_mouse = 1,
			show_special = 1,
			only_active_workspace = 1,
			multi_workspace_sort_recent_first = 1,
			workspace_change_keeps_overview = 1,
			workspace_strip_empty_mode = "continuous",
			workspace_switch_syncs_focus = 1,
			workspace_strip_snapshot_refresh_interval_ms = 500,
			workspace_close_button_enabled = 1,
			toggle_switch_mode = 0,
			close_button_enabled = 1,
			close_button_size = 18,
			close_button_color = "rgba(29292eeb)",
			close_button_hover_color = "rgba(f24d47f2)",
			close_button_glyph_color = "rgba(fffffffa)",
			workspace_number_enabled = 1,
			workspace_number_position = "center", -- top_left | top_right | bottom_left | bottom_right | top | bottom | left | right | center
			workspace_number_size = 14,
			workspace_number_color = "rgba(ffffffff)",
		},
	},
})

-- hl.bind("SUPER + Escape", hl.plugin.hymission.toggle)

hl.bind("SUPER + grave", function()
	hl.plugin.hymission.toggle("onlycurrentworkspace")
end)

-- hl.bind("Menu + comma", function()
-- 	hl.plugin.hymission.toggle("onlycurrentworkspace")
-- end)

hl.bind("SUPER + Escape", function()
	hl.plugin.hymission.toggle("forceall")
end)

-- hl.bind("SUPER + TAB", function()
-- 	hl.plugin.hymission.close()
-- end)
--
-- hl.bind("SUPER + TAB", hl.plugin.hymission.toggle)
