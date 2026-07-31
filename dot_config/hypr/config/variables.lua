-- ===========================================
-- variables.lua - Variables
-- ===========================================

local home = os.getenv("HOME")
local hiddify = home .. "/apps/Hiddify-Linux-x64-AppImage.AppImage"
local scr_noctalia_area = "noctalia msg screenshot-region 2>/dev/null"
local scr_grim_area = 'grim -g "$(slurp)" - | tee >(wl-copy) | swappy -f -'
local scr_noctalia_full = "noctalia msg screenshot-fullscreen 2>/dev/null"
local scr_grim_full = "grim - | tee >(wl-copy) | swappy -f -"

local M = {}

M.home = home

M.terminal = "foot"
M.filemanager = "thunar || pcmanfm || nautilus -w || dolphin"
M.browser = "zen-browser || helium-browser || brave || firefox"
M.telegram = "Telegram"
M.vpn = hiddify .. " || karing"

-- scripts
M.bible = home .. "/bin/others/bible"
M.stylus = home .. "/bin/others/update-stylus"
M.xkblayout = home .. "/bin/hypr/hyprxkblayout"
M.audioctl = home .. "/bin/hypr/audioctl"
M.backlightctl = home .. "/bin/hypr/backlightctl"
M.autohidebar = home .. "/bin/noctalia/autohide-bar"
M.rec = home .. "/bin/others/rec"
M.scr_area = scr_noctalia_area .. " || " .. scr_grim_area
M.scr_full = scr_noctalia_full .. " || " .. scr_grim_full

return M
