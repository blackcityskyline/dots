-- hyprview — конфигурация плагина
-- Порядок: главная область → карусель → стрип → элементы → поведение → клавиши →
-- слои → цвета → блюр → анимации → отладка. Внутри секций ключи по алфавиту.

pcall(function()
	hl.plugin.load("/home/black/dev/me/hyprview/build/hyprview.so")
end)

local ok_c, c = pcall(require, "dch.dch-colors-extended")

local function col(key, fallback)
	if ok_c and type(c[key]) == "string" then
		return c[key]
	end
	return fallback
end

-- hex "#RRGGBB" -> "#AARRGGBB"; alpha передаётся вторым аргументом
local function with_alpha(color_str, alpha_hex)
	local hex = string.match(color_str, "#?(%x%x%x%x%x%x)")
	if not hex then
		return color_str
	end
	return "#" .. alpha_hex .. hex
end

local ok_cfg, err_cfg = pcall(hl.config, {
	plugin = {
		hyprview = {
			-- ===================================================================
			-- ГЛАВНАЯ ОБЛАСТЬ — компоновка карточек
			-- ===================================================================
			counter_position = "bottom",
			gap = 36,
			layout = "rows", -- rows | grid | natural
			max_scale = 1.0,
			padding = 80,
			padding_bottom = 70,
			padding_top = 40,
			-- windows | tabs | both: both = карточка окна + карточка на каждую вкладку
			tile_mode = "windows",
			title_position = "top",

			-- ===================================================================
			-- КАРУСЕЛЬ — только в режиме all workspaces
			-- ===================================================================
			-- 0 = карусели не существует
			carousel = true,
			-- 0 = бокс фулскрин-окна; >0 = уже, чем фулскрин (обрезано по монитору)
			carousel_card_width = 0,
			-- сколько карточек в полосе, любое число
			carousel_cards = 5,
			-- состояние при открытии all workspaces снаружи; key_carousel ("c") это не obeyдает
			carousel_on_open = true,
			-- зум полосы поверх авто-вписывания: 1.0 = ровно вписаться, >1 = крупнее
			carousel_scale = 2,
			-- щелчков колеса * скорость = сдвинуто карточек; 0.5 = через два щелчка
			carousel_scroll_speed = 1.0,
			carousel_step_curve = "easeout",
			carousel_step_enabled = 1,
			carousel_step_speed = 2,

			-- ===================================================================
			-- СТРИП — геометрия ленты и состав карточек
			-- ===================================================================
			anchor = "top", -- top | bottom | left | right
			menu_position = "right", -- left | right | top | bottom
			show_all_workspaces = 0, -- 1: главный показ = все воркспейсы (expo)
			show_special = 1,
			strip_all_card = 1, -- ведущая карточка "All workspaces"
			strip_card_round = 12,
			strip_empty_mode = "neighbors", -- show | neighbors | hide
			strip_gap = 18,
			strip_height = 150,
			strip_margin = 15,
			strip_offset = 0,

			-- ===================================================================
			-- ВИД ЭЛЕМЕНТОВ — скругления, рамки, кнопки
			-- ===================================================================
			close_button = 1,
			close_button_hover_only = 1,
			close_button_icon = "✕",
			close_button_position = "top-right", -- top-right | top-left | bottom-right | bottom-left
			close_button_size = 0.5,
			close_button_visibility = "everywhere", -- shift: только в desktop-режиме | always: всегда
			hover_border_size = 2,
			preview_round = 12,
			preview_round_power = 2.0, -- 2 = круглые углы, больше = "сквирк"
			select_border_size = 2,

			-- ===================================================================
			-- ПОВЕДЕНИЕ — логика и режимы
			-- ===================================================================
			-- 1: вход нацелен на следующую карточку по MRU, 0: открыться на текущем окне
			all_advances = 1,
			browser_advances = 1,
			drag_to_swap = 1, -- драг превью на превью = свап
			exit_on_click = 1,
			exit_on_switch = 0,
			focus_follows_mouse = 1,
			hold_lift_ms = 300, -- мс удержания до подъёма при drag (press-and-hold)
			-- fill: первый свободный номер | linear: после последнего
			new_workspace_mode = "fill",
			passthrough_keys = 1,
			preview_mode = "live", -- live | snapshot
			scroll_switches_workspace = 0,
			switch_on_drop = 0, -- 1: дроп на карточку следует за воркспейсом
			switch_on_new_workspace = 1, -- "+" следует за новым воркспейсом
			-- 1: как alt-tab, одно движение в цель; 0: открыться на текущем окне
			switcher_advances = 1,
			tile_layout = "dwindle", -- none | dwindle: алгоритм дропа на стрип-карточку

			-- ===================================================================
			-- КЛАВИШИ внутри овервью
			-- ===================================================================
			alt_tab_commit_on_release = 1, -- отпустил super -> фокус на выбранном и выход
			alt_tab_modifier = "super",
			key_activate = "enter",
			key_all_workspaces = "a",
			key_browser = "b",
			key_carousel = "c", -- из one: сразу в all + карусель; из all: только карусель
			key_close = "escape",
			key_close_window = "",
			key_desktop = "shift",
			key_down = "down",
			key_left = "left",
			key_next_workspace = "grave",
			key_prev_workspace = "shift+grave",
			key_right = "right",
			key_up = "up",
			key_workspace = "1,2,3,4,5,6,7,8,9,0",
			key_workspace_mode = "jump", -- switch | jump: цифра = свитч + выход

			-- ===================================================================
			-- СЛОИ — взаимодействие с layer-shell (бары, уведомления)
			-- ===================================================================
			above_namespaces = "",
			hide_overlay_layers = 0,
			hide_top_layers = 0,

			-- ===================================================================
			-- ЦВЕТА и импорт схемы
			-- ===================================================================
			backdrop_color = "0x33070a10",
			close_button_color = with_alpha(col("primary", "e23b3b"), "e6"),
			close_button_hover_color = with_alpha(col("on_primary", "ffffff"), "f0"),
			close_glyph_color = "#ffffff",
			drop_hint_color = with_alpha(col("primary", "d0bcff"), "38"),
			hover_border = with_alpha(col("outline", "938f99"), "f0"),
			label_color = with_alpha(col("on_surface", "e6e0e9"), "f2"),
			select_border = with_alpha(col("primary", "d0bcff"), "f0"),
			shadow_color = "0x70000000",
			strip_active_border = with_alpha(col("primary", "ffffff"), "f0"),
			strip_active_color = "0x001c2c44",
			strip_all_color = with_alpha(col("primary", "d0bcff"), "d0"),
			strip_band_color = with_alpha(col("primary", "ffffff"), "24"),
			-- owns the band alpha; the colour string's own alpha is ignored
			strip_band_opacity = 14,
			strip_card_color = "0x660e131c",
			strip_hover_border = with_alpha(col("secondary", "ffffff"), "80"),
			strip_plus_color = with_alpha(col("primary", "d0bcff"), "d0"),
			-- подложка карточки карусели: карточка-рамка, окно внутри, остальное этот цвет
			surface_color = with_alpha(col("surface", "1e1e26"), "ff"),
			title_pill_color = with_alpha(col("surface_container_high", "2b2930"), "cc"),

			-- ===================================================================
			-- БЛЮР / ФОН
			-- ===================================================================
			blur = 1,
			blur_passes = 8,
			blur_resolution = 16,
			blur_size = 8,

			-- ===================================================================
			-- АНИМАЦИИ — листья
			-- ===================================================================
			animations_enabled = 1,
			close_enabled = 1,
			drag_size = 0.3667,
			grid_swap_style = "horizontal",
			jump_style = "slide", -- slide | slidevert | fade | pop | instant
			open_enabled = 1,
			pulse_enabled = 0,
			strip_swap_style = "horizontal",
			ws_enter_style = "slide",
			ws_exit_style = "slide",

			-- ===================================================================
			-- ОТЛАДКА
			-- ===================================================================
			debug_logs = 1,
			debug_trace = 1,
		},
	},
})

if not ok_cfg then
	local f = io.open("/tmp/opencode/cfg_err.txt", "w")
	f:write(tostring(err_cfg))
	f:close()
end

-- ===================================================================
-- Привязки
-- ===================================================================
-- Действия: one, all, browser, switcher, desktop.
-- all и desktop сейчас не привязаны к клавишам — вызываются жестами (hyprpad/mousetrap).
hl.bind("SUPER + grave", hl.plugin.hyprview.one, { description = "Overview: one workspace" })
hl.bind("SUPER + R", hl.plugin.hyprview.browser, { description = "Overview: browser tabs" })
hl.bind("SUPER + TAB", hl.plugin.hyprview.switcher, { description = "Overview: switcher (Tab / Shift+Tab step)" })

-- ===================================================================
-- Анимации v2 — декларативные правила
-- ===================================================================
hl.plugin.hyprview.curve("easeOutCubic", { 0.33, 1, 0.68, 1 })
hl.plugin.hyprview.curve("fluent_decel", { type = "bezier", points = { { 0, 0.2 }, { 0.4, 1 } } })

for _, a in ipairs({
	-- появление новых тайлов при rebuild (enter/exit expo, ws switch)
	{ leaf = "appear", speed = 1.2, curve = "fluent_decel" },
	-- появление карточки нового воркспейса (нажатие "+")
	{ leaf = "card", speed = 1.2 },
	-- закрытие овервью
	{ leaf = "close", speed = 1.2, curve = "fluent_decel" },
	-- drag: захват и отпускание, включая snap-back на стрипе
	{ leaf = "drop", speed = 1.3, curve = "fluent_decel" },
	-- expo: all workspaces <-> one workspace
	{ leaf = "expo_in", speed = 1.2 },
	{ leaf = "expo_out", speed = 1.2 },
	-- скольжение тайлов на сетке (reflow, rebuild)
	{ leaf = "glide", curve = "fluent_decel" },
	-- jump: цифра -> мгновенный свитч + закрытие (замещает close)
	{ leaf = "jump_in", speed = 1.3, curve = "linear" },
	{ leaf = "jump_out", speed = 1.3, curve = "linear" },
	-- открытие овервью
	{ leaf = "open", speed = 1.2, curve = "fluent_decel" },
	-- скольжение стрип-ленты при добавлении/удалении карточек
	{ leaf = "strip_step", speed = 1.2, curve = "fluent_decel" },
	-- свап окон: инициатор и партнёр (strip<->strip, grid<->strip, grid<->grid)
	{ leaf = "swap_main", speed = 1.2, curve = "fluent_decel" },
	{ leaf = "swap_partner", speed = 1.2, curve = "fluent_decel" },
	-- переключение воркспейсов внутри овервью (switch-режим)
	{ leaf = "ws_enter", style = "slide" },
	{ leaf = "ws_exit", style = "slide" },
}) do
	local ok_a, err_a = pcall(hl.plugin.hyprview.animation, a)
	if not ok_a then
		local f = io.open("/tmp/opencode/cfg_err.txt", "a")
		f:write("ANIM RULE " .. tostring(a.leaf) .. ": " .. tostring(err_a) .. "\n")
		f:close()
	end
end
