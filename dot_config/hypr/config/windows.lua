-- ===========================================
-- windows.lua - Window rules
-- ===========================================

-- Fullscreen global opacity
hl.window_rule({
	match = { fullscreen = true },
	no_blur = true,
	opacity = "1 override",
})

-- Suppress maximize events (universal)
hl.window_rule({
	name = "suppress-maximize",
	match = { class = ".*" },
	suppress_event = "maximize",
})

-- Fix some dragging issues with XWayland
hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	no_focus = true,
})

-- Browsers
hl.window_rule({
	match = { class = ".*(zen|brave|firefox|helium).*" },
	no_blur = false,
	opacity = "0.85 override",
})

hl.window_rule({
	match = {
		class = ".*(zen|brave|firefox|helium).*",
		fullscreen = true,
	},
	opacity = "1.0 override 1.0 override",
})

-- hl.window_rule({
-- 	match = {
-- 		class = "zen|helium|firefox|brave",
-- 		title = ".*(YouTube|Reddit|r/|Twitch|Wallhaven|Unsplash|image|Image|video|Video|видео|Видео|смотреть).*",
-- 	},
-- 	no_blur = true,
-- 	opacity = "1 override",
-- })

hl.window_rule({
	match = {
		class = "zen|helium|firefox|brave|.*th-ch.*",
		title = ".*(YouTube Music).*",
	},
	no_blur = false,
	opacity = "0.85 override",
})

-- Terminals — blur enabled
hl.window_rule({
	match = { class = "(kitty|alacritty|foot|rio)" },
	no_blur = false,
	-- opacity = "0.9 override",
})

hl.window_rule({
	match = {
		class = ".*Papers.*|.*zathura*.|.*Foliate*.",
	},
	float = false,
	no_blur = false,
	opacity = "0.80 override",
})

-- File managers
hl.window_rule({
	match = {
		class = ".*Nautilus.*|pcmanfm|nemo|thunar|.*files.*|.*qbittorrent.*|deluge",
	},
	float = false,
	no_blur = false,
	opacity = "0.70 override",
})

-- System panels
hl.window_rule({
	match = { class = "(.*pavucontrol.*|.*qt5ct.*|.*qt6ct.*|.*nwg-look.*)" },
	float = true,
	move = { 230, 85 },
	size = { 900, 550 },
	opacity = "0.70 override",
	stay_focused = true,
	no_blur = false,
})

hl.window_rule({
	match = { class = "(.*dev.noctalia.*|.*shelly.*)" },
	float = false,
	-- move = { 230, 100 }
	-- size = { 900, 550 }
	no_blur = false,
	opacity = "0.70 override",
})

-- Messengers
hl.window_rule({
	match = { class = "(discord|.*telegram.*)" },
	float = false,
	center = true,
	size = { 1100, 750 },
	opacity = "0.70 override",
	no_blur = false,
})

-- Media viewers
hl.window_rule({
	match = { class = "(gwenview|feh|imv|.*telegram.*)", title = ".*Media viewer.*" },
	float = true,
	size = { 800, 700 },
	center = true,
	opacity = "1.0 override",
	no_blur = true,
})

hl.window_rule({
	match = { class = "(mpv|vlc|haruna)" },
	float = true,
	size = { 700, 400 },
	center = true,
	opacity = "1.0 override",
	no_blur = true,
})

-- Picture-in-Picture
hl.window_rule({
	match = { title = "(Picture-in-Picture|PiP)" },
	float = true,
	pin = true,
	opacity = "1.0 override",
	size = { 350, 220 },
	move = { 1000, 20 },
	no_blur = true,
})

-- Kdenlive
hl.window_rule({
	match = { class = "(org.kde.kdenlive)" },
	float = false,
	no_blur = true,
	opacity = "1.0 override",
})

hl.window_rule({
	match = { class = "(heroic|obsidian|.*Obsidian.*|.*easyeffects.*|.*pi-agent-desktop.*)" },
	no_blur = false,
	opacity = "0.70 override",
})

hl.window_rule({
	match = { class = ".*Software.*|.*Amberol.*|.*Resources.*|.*Fragments.*|.*Authenticator.*|.*pdf_metadata.*" },
	no_blur = false,
	opacity = "0.70 override",
})

local suppressMaximizeRule = hl.window_rule({
	-- Ignore maximize requests from all apps. You'll probably like this.
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)
