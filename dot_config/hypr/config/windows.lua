-- ===========================================
-- windows.lua - Window rules
-- ===========================================

-- Fullscreen global opacity
hl.window_rule({
	match = { fullscreen = true },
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

-- Browsers — no blur, opaque
hl.window_rule({
	match = { class = ".*(zen|brave|firefox|helium).*" },
	no_blur = false,
	opacity = "0.85 override",
})

hl.window_rule({
	match = {
		class = "zen|brave|firefox|helium",
		title = ".*(YouTube|Reddit|r/|Twitch|Tradingview|TradingView|Wallhaven|Unsplash|image|Image|video|Video|видео|Видео|смотреть).*",
	},
	no_blur = true,
	opacity = "1 override",
})

hl.window_rule({
	match = {
		class = "zen|brave|firefox|helium|.*th-ch.*",
		title = ".*(Music).*",
	},
	no_blur = false,
	opacity = "0.85 override",
})

-- Terminals — blur enabled
hl.window_rule({
	match = { class = "(kitty|alacritty|foot)" },
	no_blur = false,
	-- opacity = "0.9 override",
})

-- File managers
hl.window_rule({
	match = {
		class = ".*Nautilus.*|pcmanfm|nemo|thunar|.*files.*|.*qbittorrent.*|deluge",
	},
	float = false,
	no_blur = false,
	opacity = "0.75 override",
})

-- System panels
hl.window_rule({
	match = { class = "(.*pavucontrol.*|.*qt5ct.*|.*qt6ct.*)" },
	float = true,
	move = { 230, 85 },
	size = { 900, 550 },
	opacity = "0.85 override",
	stay_focused = true,
	no_blur = true,
})

hl.window_rule({
	match = { class = "(.*dev.noctalia.*)" },
	float = false,
	-- move = { 230, 100 }
	-- size = { 900, 550 }
	no_blur = false,
	opacity = "0.80 override",
})

-- Network / Bluetooth apps
hl.window_rule({
	match = { class = "(com.network.manager|com.ezratweaver.AdwBluetooth)" },
	float = true,
	move = { 100, 200 },
	size = { 400, 330 },
	opacity = "0.80 override",
	no_blur = false,
})

-- Messengers
hl.window_rule({
	match = { class = "(discord|.*telegram.*)" },
	float = false,
	center = true,
	size = { 1100, 750 },
	opacity = "1.0 override",
	no_blur = true,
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

-- hl.window_rule({
-- 	match = { class = "(mpv|vlc|haruna)", title = "(.*live.*)" },
-- 	float = true,
-- 	pin = true,
-- 	opacity = "1.0 override 1.0 override",
-- 	size = { 350, 220 },
-- 	move = { 1000, 20 },
-- 	no_blur = true,
-- })

-- Kdenlive
hl.window_rule({
	match = { class = "(org.kde.kdenlive)" },
	float = false,
	center = true,
	no_blur = true,
	opacity = "1.0 override",
})

-- Games
hl.window_rule({
	match = { class = "(Minecraft)" },
	float = true,
	center = true,
	no_blur = true,
	opacity = "1.0 override",
	no_anim = true,
	confine_pointer = true,
})

hl.window_rule({
	match = { class = "(heroic|obsidian)" },
	float = false,
	no_blur = false,
	opacity = "0.85 override",
})

local suppressMaximizeRule = hl.window_rule({
	-- Ignore maximize requests from all apps. You'll probably like this.
	name = "suppress-maximize-events",
	match = { class = ".*" },

	suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)
