-- ===========================================
-- Layer rules
-- ===========================================

-- Noctalia Shell
hl.layer_rule({
	match = { namespace = "^(noctalia-dock|snappy-switcher|noctalia-panel)" },
	blur = true,
	ignore_alpha = 0.5,
})

hl.layer_rule({
	match = { namespace = "^(.*noctalia-bar.*)" },
	blur = true,
	ignore_alpha = 0.5,
})

-- Waybar — no blur
hl.layer_rule({
	match = { namespace = "^(waybar)$" },
	blur = false,
	ignore_alpha = 0.2,
})

-- Launchers — blur
hl.layer_rule({
	match = { namespace = "^(rofi|wofi|swayosd|.*vicinae.*)" },
	blur = true,
	ignore_alpha = 0.5,
})

-- Hyprbars
hl.layer_rule({
	match = { namespace = "^(hyprbars)$" },
	no_anim = true,
})

-- Terminal layers
hl.layer_rule({
	match = { namespace = "^(kitty|alacritty|foot)$" },
	blur = true,
	ignore_alpha = 0.1,
})

-- Logout dialog
hl.layer_rule({
	match = { namespace = "logout_dialog" },
	blur = true,
	animation = "slide right",
	dim_around = true,
	xray = false,
})

-- Swaync
hl.layer_rule({
	match = { namespace = "^(.*swaync*.|.*notification*.)" },
	blur = true,
	ignore_alpha = 0.5,
	animation = "slide top",
})
