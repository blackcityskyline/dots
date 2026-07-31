-- ===========================================
-- execs.lua - autostart settings
-- ===========================================

hl.on("hyprland.start", function()
	local home = os.getenv("HOME")

	-- System / dbus
	hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP DISPLAY")
	hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP DISPLAY")
	hl.exec_cmd("systemctl --user stop xdg-desktop-portal && systemctl --user start xdg-desktop-portal")
	hl.exec_cmd("/usr/lib/oo7-daemon")

	-- Desktop environment
	hl.exec_cmd(home .. "/bin/others/swaybg-splash set >> " .. home .. "/.cache/swaybg-splash/debug.log 2>&1")
	hl.exec_cmd("noctalia -d")
	hl.exec_cmd("hypridle")
	hl.exec_cmd("hyprpm reload -n")
	hl.exec_cmd("wl-paste --watch cliphist store") -- Clipboard history
	hl.exec_cmd("vicinae server")
	hl.exec_cmd(home .. "/.local/bin/edgepad daemon --config ~/.config/edgepad/hypr-edgepad.toml")

	-- Hardware
	hl.exec_cmd(home .. "/bin/others/bt_autoconnect.sh") -- Auto-connect Bluetooth devices
	hl.exec_cmd(home .. "/bin/others/qcyfixauto")
	hl.exec_cmd(home .. "/bin/hypr/hyprxkb") -- Keyboard layout control

	-- Apps and utilities
	hl.exec_cmd("sh -c '[ -f " .. home .. "/.cache/hyprvisuals ] && " .. home .. "/bin/hypr/hyprvisuals'")
	hl.exec_cmd(home .. "/dev/me/twtv/twtv-notify")
	hl.exec_cmd(home .. "/bin/others/greeting daemon")
	hl.exec_cmd(home .. "/.cargo/bin/shy")
	hl.exec_cmd("sh -c 'sleep 2 && sudo /usr/bin/plymouth quit'")

	-- hl.exec_cmd("waybar")
	-- hl.exec_cmd("swayosd-server -s ~/.config/swayosd/style.css")
	-- hl.exec_cmd(home .. "/bin/others/swaybg-splash")
	-- hl.exec_cmd("sleep 12 && swaync")
	-- hl.exec_cmd(home .. "/.config/rofi/nightshift/rofi-nightshift on")

	-- Autostart apps on special workspaces
	-- hl.exec_cmd("[workspace special:magic silent] zen-browser")
end)
