-- ===========================================
-- misc.lua — Miscellaneous & Other settings
-- ===========================================

hl.config({
	render = {
		direct_scanout = 0,
		new_render_scheduling = false,
	},
	cursor = {
		no_hardware_cursors = 0,
		enable_hyprcursor = true,
		zoom_factor = 1.0,
	},
	xwayland = {
		force_zero_scaling = true,
		-- use_nearest_neighbor = true,
	},
	general = {
		allow_tearing = false,
	},
	debug = {
		vfr = true,
		damage_tracking = 2,
		log_damage = true,
	},
	misc = {
		-- Визуальные настройки
		force_default_wallpaper = 0,
		disable_hyprland_logo = true,
		disable_splash_rendering = true,

		-- Производительность
		vrr = 0,
		mouse_move_enables_dpms = true,
		key_press_enables_dpms = true,
		always_follow_on_dnd = true,
		animate_manual_resizes = false, -- Disabled for better resize performance
		animate_mouse_windowdragging = false, -- Disabled for smoother dragging
		disable_autoreload = false,
		render_unfocused_fps = 30,

		-- Фокус и управление окнами
		focus_on_activate = true,
		mouse_move_focuses_monitor = true,

		-- Дополнительное поведение
		allow_session_lock_restore = true,
		background_color = "#000000",
		close_special_on_empty = true,
		on_focus_under_fullscreen = 0,
		initial_workspace_tracking = 0,
		middle_click_paste = true,
		enable_anr_dialog = true,
		anr_missed_pings = 10,

		-- Уменьшение использования ресурсов
		enable_swallow = false,
	},
	layers = {
		layers_hog_keyboard_focus = true,
	},
})
