-- Loaded by hyprpm; this file only applies settings and binds.
if hl.plugin.hyprcapture == nil then
	return
end

local ok_c, c = pcall(require, "dch.dch-colors-extended")
local function col(key, fallback)
	if ok_c and type(c[key]) == "string" then
		return c[key]
	end
	return fallback
end
local function with_alpha(color_str, alpha_hex)
	local hex = string.match(color_str, "#?(%x%x%x%x%x%x)")
	if not hex then
		return color_str
	end
	return "#" .. alpha_hex .. hex
end

local ok_cfg, err_cfg = pcall(hl.config, {
	plugin = {
		hyprcapture = {
			-- based on defaults, adjust as needed
		},
	},
})

if not ok_cfg then
	print("hyprcapture config error:", err_cfg)
end

-- Binds

-- Numpad 1
-- hl.bind("SUPER + KP_END", function()
-- 	hl.plugin.hyprcapture.open("fullscreen")
-- end)
--
-- -- Numpad 2
-- hl.bind("SUPER+KP_DOWN", hl.plugin.hyprcapture.open)

--Numpad 3
hl.bind("SUPER+KP_Page_Down", hl.plugin.hyprcapture.open_editor)
hl.bind("SUPER+PRINT", hl.plugin.hyprcapture.open_editor)

-- Numpad 4
-- hl.bind("SUPER+KP_LEFT",

-- Numpad 5
hl.bind("SUPER+KP_BEGIN", hl.plugin.hyprcapture.record_toggle)

-- Numpad 6
-- hl.bind("SUPER+KP_RIGHT",
