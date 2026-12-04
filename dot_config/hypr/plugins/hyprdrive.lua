pcall(function()
	hl.plugin.load("/home/black/.config/hypr/plugins/hyprdrive.so")
end)

if hl.plugin and hl.plugin.hyprdrive then
	hl.config({
		plugin = {
			hyprdrive = {},
		},
	})

	hl.bind("SUPER + TAB", hl.plugin.hyprdrive.overview("toggle all"))
	hl.bind("SUPER + H", hl.plugin.hyprdrive.minimize("window"))
end
