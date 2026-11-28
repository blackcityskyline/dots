-- ===========================================
-- Layer rules
-- ===========================================

hl.layer_rule({
	name = "shell",
	match = { namespace = ".*(capsule-panel|capsule-settings|noctalia|dms).*" },
	-- no_anim = true,
	ignore_alpha = 0.1,
	blur = true,
	blur_popups = true,
})

-- Launchers — blur (alternation inside one wildcard pair)
hl.layer_rule({
	name = "launchers",
	match = { namespace = ".*(rofi|wofi|hyprpicker|vicinae).*" },
	ignore_alpha = 0.5,
	blur = true,
	blur_popups = true,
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

hl.layer_rule({
	name = "skwd-wall-picker",
	match = { namespace = ".*(skwd-wall).*" },
	blur = true,
	blur_popups = true,
	ignore_alpha = 0.5,
})

-- Skwd wallpaper renderers — this IS the wallpaper, never blur it.
-- skwd-wall-vk is the transition renderer (separate surface spawned on every
-- apply), so it needs the same rule. no_anim only kills the fade-out snapshot:
-- the pop-in style comes from the `animation` rule (layersIn = popin in the
-- active preset), hence animation = "fade".
hl.layer_rule({
	name = "skwd-paper",
	match = { namespace = ".*(skwd-paper|skwd-paper-stationary|skwd-wall-vk).*" },
	blur = false,
	no_anim = true,
	animation = "fade",
})

-- Region selector (slurp) — never pop in, and no fade-out snapshot: grim runs
-- right after slurp exits and would capture the fading overlay.
hl.layer_rule({
	name = "screenshot-select",
	match = { namespace = "^(selection|slurp)$" },
	no_anim = true,
	animation = "fade",
})
