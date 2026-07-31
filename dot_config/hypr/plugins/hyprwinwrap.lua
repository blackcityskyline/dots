-- example: foot --app-id=window-bg -o colors.alpha=0.0 [path-to-script]
-- example: xterm -class window-bg [path-to-script]

-- class is an EXACT match and NOT a regex! Use `hyprctl clients` to find it.
-- You may match on `class` and/or `title`. pos_*/size_* are percentages.
if hl.plugin.hyprwinwrap ~= nil then
	hl.plugin.hyprwinwrap.window({
		class = "window-bg",
		title = "window-bg",
		layer = 0,
		pos_x = 0,
		pos_y = 0,
		size_x = 100,
		size_y = 97,
	})
	-- Second bg window sitting in the centre on top of the first,
	-- useful for showing a visualizer only on a portion of the screen.
	hl.plugin.hyprwinwrap.window({
		class = "window-bg2",
		title = "window-bg2",
		layer = 1,
		pos_x = 25,
		pos_y = 25,
		size_x = 50,
		size_y = 50,
	})
end
