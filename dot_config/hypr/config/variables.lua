-- variables.lua — Commands & scripts

local home = os.getenv("HOME")
local M = { home = home }

-- Proper fallback: exec replaces shell so only the FIRST found binary runs.
-- Unlike `||`, if that app crashes the shell is gone — no cascade.
local function fallback(...)
	local p = {}
	for _, cmd in ipairs({ ... }) do
		local bin = cmd:match("^(%S+)")
		p[#p + 1] = ("command -v %s >/dev/null 2>&1 && exec %s"):format(bin, cmd)
	end
	return "sh -c '" .. table.concat(p, " || ") .. "'"
end

-- Apps
M.terminal = "foot"
M.filemanager = fallback("dfiles", "hyprfm", "strata", "nautilus -w", "thunar", "pcmanfm", "dolphin")
M.browser = fallback("zen-browser", "helium-browser", "brave", "firefox")
M.telegram = "Telegram"
M.vpn = fallback(home .. "/apps/Hiddify-Linux-x64-AppImage.AppImage", "karing")

-- Scripts
M.bible = home .. "/bin/others/bible"
M.audioctl = home .. "/bin/hypr/audioctl"
M.backlightctl = home .. "/bin/hypr/backlightctl"
M.autohidebar = home .. "/bin/noctalia/autohide-bar"
M.float_toggle = home .. "/bin/hypr/float-toggle"
M.layout_toggle = home .. "/bin/hypr/layout-toggle"
M.record = "noctalia msg plugin noctalia/screen_recorder:service all toggle || " .. home .. "/bin/others/rec"
-- HyprCapture overlay first: `hyprctl eval` exits non-zero when the plugin is
-- missing, so the `||` chain falls through to Noctalia, then the grim script.
M.scr_area = "hyprctl eval \"hl.plugin.hyprcapture.open('region')\" >/dev/null 2>&1 || noctalia msg screenshot-region 2>/dev/null || " .. home .. "/bin/others/screenshot area"
M.scr_full = "hyprctl eval \"hl.plugin.hyprcapture.open('fullscreen')\" >/dev/null 2>&1 || noctalia msg screenshot-fullscreen 2>/dev/null || " .. home .. "/bin/others/screenshot full"

return M
