hl.config({
	plugin = {
		hyprbars = {
			-- bar_height = 20,
			-- on_double_click = "hyprctl eval 'hl.dispatch(hl.dsp.window.fullscreen())'",
		},
	},
})

-- hl.plugin.hyprbars.add_button({
-- 	bg_color = "rgb(696969)",
-- 	fg_color = "rgb(ffffff)",
-- 	size = 12,
-- 	icon = "X",
-- 	action = "exec hyprctl eval 'hl.dispatch(hl.dsp.window.close())'",
-- })

-- hl.plugin.hyprbars.add_button({
-- 	bg_color = "rgb(696969)",
-- 	fg_color = "rgb(000000)",
-- 	size = 12,
-- 	icon = "□",
-- 	action = "exec hyprctl eval 'hl.dispatch(hl.dsp.window.float({ action = \"toggle\" }))'",
-- })
--
-- hl.plugin.hyprbars.add_button({
-- 	bg_color = "rgb(696969)",
-- 	fg_color = "rgb(000000)",
-- 	size = 12,
-- 	icon = ">",
-- 	action = "exec hyprctl eval 'hl.dispatch(hl.dsp.window.move({ workspace = \"empty\" }))'",
-- })
--
-- hl.plugin.hyprbars.add_button({
-- 	bg_color = "rgb(696969)",
-- 	fg_color = "rgb(000000)",
-- 	size = 12,
-- 	icon = "<",
-- 	action = "exec hyprctl eval 'hl.dispatch(hl.dsp.window.move({ workspace = \"-1\" }))'",
-- })

-- function apply_no_bar_to_classes(classes)
-- 	local pattern = "^( " .. table.concat(classes, "|") .. " )$"
-- 	hl.window_rule({
-- 		match = { class = pattern },
-- 		["hyprbars:no_bar"] = true,
-- 	})
-- end

-- local my_classes = {
-- 	-- "org.gnome.Nautilus",
-- 	-- "pcmanfm",
-- 	-- "zen",
-- 	-- "brave",
-- 	-- "firefox",
-- 	-- "helium",
-- 	-- "app.hiddify.com",
-- 	-- "karing",
-- }
-- apply_no_bar_to_classes(my_classes)

-- hl.window_rule({
-- 	name = "BAR INACTIVE",
-- 	match = {
-- 		focus = false,
-- 	},
-- 	["hyprbars:bar_color"] = "rgb(1c1c1e)",
-- 	["hyprbars:title_color"] = "rgb(636366)",
-- })
